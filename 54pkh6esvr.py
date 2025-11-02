import json


def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event dict that contains the request parameters
    context (object): The context object that provides information about the Lambda invocation
    
    Returns:
    dict: A response object with statusCode and body
    """
    # Create the response
    response = {
        "statusCode": 200,
        "headers": {
            "Content-Type": "application/json"
        },
        "body": json.dumps({
            "message": "Success! The Lambda function executed successfully.",
            "status": "ok"
        })
    }
    
    return response