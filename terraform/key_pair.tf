resource "aws_key_pair" "deployer" {
  key_name   = "devops-learning-deployer"
  public_key = var.bootstrap_public_key
}
