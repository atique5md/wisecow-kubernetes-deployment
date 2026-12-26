# Control plane security group
resource "aws_security_group" "control_plane" {
  name        = "k8s-control-plane-sg"
  description = "Security group for Kubernetes control plane"
  vpc_id      = aws_vpc.k8s.id

  tags = {
    Name = "k8s-control-plane-sg"
  }
}

# Worker security group
resource "aws_security_group" "worker" {
  name        = "k8s-worker-sg"
  description = "Security group for Kubernetes workers"
  vpc_id      = aws_vpc.k8s.id

  tags = {
    Name = "k8s-worker-sg"
  }
}

#Allow SSH on both security groups
resource "aws_vpc_security_group_ingress_rule" "control_plane_ssh" {
  security_group_id = aws_security_group.control_plane.id
  cidr_ipv4         = var.my_ip
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "worker_ssh" {
  security_group_id = aws_security_group.worker.id
  cidr_ipv4         = var.my_ip
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"
}

#Allow control plane and workers to communicate
locals {
  cluster_communication = {
    control_to_control = {
      destination = aws_security_group.control_plane.id
      source      = aws_security_group.control_plane.id
    }

    worker_to_control = {
      destination = aws_security_group.control_plane.id
      source      = aws_security_group.worker.id
    }

    control_to_worker = {
      destination = aws_security_group.worker.id
      source      = aws_security_group.control_plane.id
    }

    worker_to_worker = {
      destination = aws_security_group.worker.id
      source      = aws_security_group.worker.id
    }
  }
}

resource "aws_vpc_security_group_ingress_rule" "cluster" {
  for_each = local.cluster_communication

  security_group_id            = each.value.destination
  referenced_security_group_id = each.value.source
  ip_protocol                  = "-1"
  description                  = each.key
}

#Allow outbound internet access
locals {
  cluster_security_groups = {
    control_plane = aws_security_group.control_plane.id
    worker        = aws_security_group.worker.id
  }
}

resource "aws_vpc_security_group_egress_rule" "internet" {
  for_each = local.cluster_security_groups

  security_group_id = each.value
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}