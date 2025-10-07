#!/bin/bash

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
TARGET_DIR="$(dirname "$SCRIPT_DIR")/target"

REGION_ID="$(aws configure get region)"
ZIP_FILE_PATH="$TARGET_DIR/aws_lambda/aws-ballerina-lambda-functions.zip"
LAMBDA_ROLE_ARN="$(aws iam get-role --role-name balambda-role --query Role.Arn --output text)"
