module "eks" {
  # Import module from terraform-aws-modules/eks/aws
  source  = "terraform-aws-modules/eks/aws"
  version = "20.24.0" # stable version compatible with AWS provider v5.x

  # EKS cluster configuration
  cluster_name                   = local.name
  cluster_version                = "1.30"
  cluster_endpoint_private_access = true

  vpc_id                         = module.vpc.vpc_id
  subnet_ids                     = module.vpc.private_subnets
  control_plane_subnet_ids       = module.vpc.intra_subnets

  cluster_addons = {
    vpc-cni = {
      most_recent = true
    }
    kube-proxy = {
      most_recent = true
    }
    coredns = {
      most_recent = true
    }
  }

  # Node group defaults
  eks_managed_node_group_defaults = {
    instance_types                         = ["t2.micro", "t3.micro", "t3a.micro"]
    attach_cluster_primary_security_group  = true
  }

  # Managed node groups
  eks_managed_node_groups = {
    cluster-node-group = {
      desired_size  = 2
      min_size      = 1
      max_size      = 3
      instance_types = ["t2.medium"]
      capacity_type  = "SPOT"
    }
  }

  tags = {
    Terraform   = "true"
    Environment = local.env
  }
}
