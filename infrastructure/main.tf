provider "aws" {
  access_key                  = "test"
  secret_key                  = "test"
  region                      = "ap-northeast-2"
  
  # LocalStack을 위한 검증 우회 설정
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  # AWS 서비스 요청을 localhost:4566 으로 가로채기
  endpoints {
    apigateway = "http://localhost:4566"
    sqs        = "http://localhost:4566"
    lambda     = "http://localhost:4566"
    iam        = "http://localhost:4566"
  }
}
