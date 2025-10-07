#!/bin/bash

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)

. "$SCRIPT_DIR/common.sh"

jq -c -r ".[]" "$TARGET_DIR/aws-lambda.json" | while read -r FUNCTION_NAME; do
	set -x
	aws lambda update-function-code \
		--function-name "balambda-$FUNCTION_NAME" \
		--zip-file "fileb://$ZIP_FILE_PATH"
	set +x
done
