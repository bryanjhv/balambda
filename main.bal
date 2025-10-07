import ballerina/io;
import ballerinax/aws.lambda;

@lambda:Function
public function echo(lambda:Context ctx, json input) returns json {
	io:println(input.toJsonString());
	return input;
}

@lambda:Function
public function recv(lambda:Context ctx, lambda:SQSEvent input) {
	io:println(input.Records.toJsonString());
}
