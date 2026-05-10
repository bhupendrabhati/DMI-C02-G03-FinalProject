resource "aws_eks_node_group" "nodes" {

  cluster_name    = aws_eks_cluster.petclinic.name
  node_group_name = "petclinic-nodes"

  node_role_arn = aws_iam_role.eks_node_role.arn

  subnet_ids = [
    aws_subnet.subnet1.id,
    aws_subnet.subnet2.id
  ]

  scaling_config {

    desired_size = 2
    max_size     = 3
    min_size     = 1
  }

  instance_types = ["t3.medium"]
}