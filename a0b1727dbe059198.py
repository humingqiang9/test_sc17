def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Args:
        event: The event data passed to the Lambda function
        context: The runtime information of the Lambda function
    
    Returns:
        dict: A response with success status and message
    """
    return {
        'statusCode': 200,
        'body': 'Success: Lambda function executed successfully!'
    }