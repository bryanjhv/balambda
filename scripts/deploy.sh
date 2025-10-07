#!/bin/bash

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)

. "$SCRIPT_DIR/common.sh"

jq -c -r ".[]" "$TARGET_DIR/aws-lambda.json" | while read -r FUNCTION_NAME; do
	set -x
	aws lambda create-function \
		--function-name "balambda-$FUNCTION_NAME" \
		--zip-file "fileb://$ZIP_FILE_PATH" \
		--handler "balambda.$FUNCTION_NAME" \
		--runtime "provided.al2023" \
		--role "$LAMBDA_ROLE_ARN" \
		--layers "arn:aws:lambda:$REGION_ID:367134611783:layer:ballerina-jre21:1" \
		--memory-size 512 \
		--timeout 10
	set +x
done
