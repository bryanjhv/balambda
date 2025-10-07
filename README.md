# balambda

AWS Lambda functions with Ballerina stack.

## Deployment

1.  Create an AWS IAM Role named `balambda-role`.

    Policies:
    - AWSLambdaBasicExecutionRole
    - AWSLambda_FullAccess
    - AWSLambdaSQSQueueExecutionRole (for SQS example)

2.  Open the repository inside a DevContainer-supported editor (VSCode, etc).

3.  Setup your AWS profile or use default:

    ```bash
    export AWS_PROFILE=myprofile
    ```

4.  Create the Ballerina build:

    ```bash
    bal build
    ```

5.  Deploy the functions in `main.bal`:

    ```bash
    ./scripts/deploy.sh
    ```

6.  Make changes and update functions:

    ```bash
    ./scripts/update.sh
    ```

## License

This project is released under the [MIT license](LICENSE.txt).
