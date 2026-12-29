resource "random_pet" "random_s3_bucket_name" {
  length = 2
}

resource "aws_s3_bucket" "my_bucket" {
  bucket = "my-bucket-${random_pet.random_s3_bucket_name.id}"
}

resource "aws_s3_object" "text_file" {
  bucket = aws_s3_bucket.my_bucket.id
  key    = "hello.txt"
  source = "hello.txt"
}