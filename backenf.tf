terraform{
    backend "s3"{
        bucket = "my-dev-tf-state-bucketss"
        key    = "main"
        region = "us-west-2"
        dynamodb_table = "my-dynamodb-table"
    }

}
