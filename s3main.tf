resource "aws_s3_bucket" "misconfigured_data_store" {
  bucket = "my-sensitive-data-bucket"
  acl    = "public-read" # This grants public read access to the bucket and its objects
}

resource "aws_s3_bucket_public_access_block" "misconfigured_public_access_block" {
  bucket = aws_s3_bucket.misconfigured_data_store.id

  block_public_acls       = false # Disables blocking public ACLs
  block_public_policy     = false # Disables blocking public bucket policies
  ignore_public_acls      = false # Disables ignoring public ACLs
  restrict_public_buckets = false # Disables restricting access to public buckets
}
