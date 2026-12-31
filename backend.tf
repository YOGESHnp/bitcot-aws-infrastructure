terraform {
  backend "s3" {
    bucket       = "bitcot-tfstate-yogeshnp"
    key          = "terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
