

resource "aws_s3_bucket" "remote_state_bucket" {
  bucket = "remote-state-bucket"
  region = "us-east-1"

  tags = {
    Name        = "remote-state-bucket"
  }

}


