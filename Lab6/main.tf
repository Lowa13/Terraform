# 1. Récupération du VPC partagé Lab5-6 et de son Internet Gateway
data "aws_vpc" "lab" {
  filter {
    name   = "tag:Name"
    values = ["Lab5-6"]
  }
}

data "aws_internet_gateway" "lab" {
  filter {
    name   = "attachment.vpc-id"
    values = [data.aws_vpc.lab.id]
  }
}

# 2. Création de 2 sous-réseaux privés (pour RDS) et 1 sous-réseau public en eu-west-3a (pour le Bastion)
resource "aws_subnet" "private_a" {
  vpc_id            = data.aws_vpc.lab.id
  cidr_block        = "192.168.206.0/24"
  availability_zone = "eu-west-3a"

  tags = {
    Name = "student_6_19_Private_a"
  }
}

resource "aws_subnet" "private_b" {
  vpc_id            = data.aws_vpc.lab.id
  cidr_block        = "192.168.219.0/24"
  availability_zone = "eu-west-3b"

  tags = {
    Name = "student_6_19_Private_b"
  }
}

resource "aws_subnet" "public_a" {
  vpc_id                  = data.aws_vpc.lab.id
  cidr_block              = "192.168.19.0/24"
  availability_zone       = "eu-west-3a"
  map_public_ip_on_launch = true

  tags = {
    Name = "student_6_19_Public_a"
  }
}

resource "aws_route_table" "public" {
  vpc_id = data.aws_vpc.lab.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = data.aws_internet_gateway.lab.id
  }

  tags = {
    Name = "student_6_19_public_rt"
  }
}

resource "aws_route_table_association" "public_a" {
  subnet_id      = aws_subnet.public_a.id
  route_table_id = aws_route_table.public.id
}

# 3. Security Group de la base RDS
resource "aws_security_group" "rds" {
  name        = "student_6_19_rds_sg"
  description = "Autorise PostgreSQL (5432) depuis le Bastion de Student B"
  vpc_id      = data.aws_vpc.lab.id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "student_6_19_rds_sg"
  }
}

# Step 3 : ajout de la règle entrante PostgreSQL dès que Student B fournit son SG ID
resource "aws_vpc_security_group_ingress_rule" "postgres_from_bastion" {
  count                        = var.bastion_sg_id != null ? 1 : 0
  security_group_id            = aws_security_group.rds.id
  referenced_security_group_id = var.bastion_sg_id
  from_port                    = 5432
  to_port                      = 5432
  ip_protocol                  = "tcp"
}

# 4. DB Subnet Group regroupant nos 2 sous-réseaux privés
resource "aws_db_subnet_group" "private" {
  name       = "student-6-19-db-subnet-group"
  subnet_ids = [aws_subnet.private_a.id, aws_subnet.private_b.id]

  tags = {
    Name = "student-6-19-db-subnet-group"
  }
}

# 5. Base de données RDS PostgreSQL
resource "aws_db_instance" "postgres" {
  identifier             = "student-6-19-postgres"
  engine                 = "postgres"
  engine_version         = "14"
  instance_class         = "db.t3.micro"
  allocated_storage      = 20
  db_name                = "labdb"
  username               = "labadmin"
  password               = var.db_password
  db_subnet_group_name   = aws_db_subnet_group.private.name
  vpc_security_group_ids = [aws_security_group.rds.id]
  publicly_accessible    = false
  skip_final_snapshot    = true
  apply_immediately      = true
}

# 6. Stockage des identifiants dans AWS SSM Parameter Store (pour Student B)
resource "aws_ssm_parameter" "endpoint" {
  name  = "/lab6/db/student_6_19/endpoint"
  type  = "String"
  value = aws_db_instance.postgres.address
}

resource "aws_ssm_parameter" "port" {
  name  = "/lab6/db/student_6_19/port"
  type  = "String"
  value = tostring(aws_db_instance.postgres.port)
}

resource "aws_ssm_parameter" "dbname" {
  name  = "/lab6/db/student_6_19/dbname"
  type  = "String"
  value = aws_db_instance.postgres.db_name
}

resource "aws_ssm_parameter" "username" {
  name  = "/lab6/db/student_6_19/username"
  type  = "String"
  value = aws_db_instance.postgres.username
}

resource "aws_ssm_parameter" "password" {
  name  = "/lab6/db/student_6_19/password"
  type  = "SecureString"
  value = var.db_password
}
