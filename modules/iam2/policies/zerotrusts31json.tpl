{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "AllowTrustedRoleAccess",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::change:role/TrustedAppRole"
      },
      "Action": [
        "s3:GetObject",
        "s3:PutObject",
        "s3:ListBucket"
      ],
      "Resource": [
        "arn:aws:s3:::${bucket_name}",
        "arn:aws:s3:::${bucket_name}/*"
      ]
    }
  ]
}