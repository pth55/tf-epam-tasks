resource "aws_key_pair" "ssh_key_pair" {
  key_name   = "cmtr-58ir3aht-keypair"
  public_key = var.ssh_key

  tags = {
    Project = "epam-tf-lab"
    ID      = "cmtr-58ir3aht"
  }
}