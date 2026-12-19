resource "aws_lambda_function" "example" {
  function_name = "example_lambda"
  role          = aws_iam_role.lambda_exec.arn ##IAM Role ARN for the Lambda function to assume
  handler       = "lambda_function_payload.lambda_handler"
  runtime       = "python3.9"

  filename = "lambda_function_payload.zip" #Script file for the Lambda function, which should be zipped and uploaded to S3 or provided locally

  source_code_hash = filebase64sha256("lambda_function_payload.zip")

}
##Create an IAM role for the Lambda function
resource "aws_iam_role" "lambda_exec" {
  name = "lambda_exec_role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      },
    ]
  })
}
##Create an IAM policy for the Lambda function to allow it to write logs to CloudWatch and attach it to the IAM role
resource "aws_iam_role_policy" "lambda_policy" {
  name = "lambda_policy"
  role = aws_iam_role.lambda_exec.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents",
        ]
        Effect   = "Allow"
        Resource = "*"
      },
    ]
  })
}
##Event bridge IAM role to allow EventBridge to invoke the Lambda function
resource "aws_iam_role" "eventbridge_invoke_lambda" {
  name = "eventbridge_invoke_lambda"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "scheduler.amazonaws.com"
        }
      },
    ]
  })
}

##IAM Policy to allow EventBridge to invoke the Lambda function and attach it to the IAM role
resource "aws_iam_role_policy" "eventbridge_invoke_lambda_policy" {
  name = "eventbridge_invoke_lambda_policy"
  role = aws_iam_role.eventbridge_invoke_lambda.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "lambda:InvokeFunction",
        ]
        Effect   = "Allow"
        Resource = aws_lambda_function.example.arn
      },
    ]
  })
}

resource "aws_scheduler_schedule" "example" {
  name        = "example-schedule"
  description = "Example schedule to trigger Lambda function every 5 minutes"
  flexible_time_window {
    mode = "OFF"
  }
  schedule_expression = "cron(0/5 * * * ? *)" # Every 5 minutes
  target {
    arn      = aws_lambda_function.example.arn
    role_arn = aws_iam_role.eventbridge_invoke_lambda.arn
  }
}