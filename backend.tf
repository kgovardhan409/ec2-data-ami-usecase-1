terraform {
  backend "s3" {
    bucket = "terrafrom-data-ec2"
    key    = "dev-terrafrom-state"
    region = "ap-south-1"
  }
}