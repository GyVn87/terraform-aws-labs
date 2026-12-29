# Lab: IAM Role with S3 Read-Only Access

## Objectives
- Using Terraform to provision an S3 bucket and a `.txt` file
- Create an IAM role that allows:
    - Listing all buckets in the account (`s3:ListAllMyBuckets` on `*`)
    - Listing objects inside the target bucket (`s3:ListBucket` on the bucket ARN)
    - Reading objects inside the target bucket (`s3:GetObject` on `<bucket_arn>/*`)

## What I learned
- There was a mistake I have realized is that `s3:GetObject` requires object-level ARNs (`${aws_s3_bucket.my_bucket.arn}/*`), not just the bucket ARN (`${aws_s3_bucket.my_bucket.arn}`).
