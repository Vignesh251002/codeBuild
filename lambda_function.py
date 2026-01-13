import json
import os
import datetime

def lambda_handler(event, context):
    """
    Simple Lambda function that returns a greeting and current time
    """
    
    # Extract request details
    http_method = event.get('httpMethod', 'UNKNOWN')
    path = event.get('path', '/')
    
    # Get current time
    current_time = datetime.datetime.now().isoformat()
    
    # Create response
    response = {
        'statusCode': 200,
        'headers': {
            'Content-Type': 'application/json',
            'Access-Control-Allow-Origin': '*'
        },
        'body': json.dumps({
            'message': 'Hello from Simple Lambda Function!',
            'timestamp': current_time,
            'method': http_method,
            'path': path,
            'environment': os.getenv('AWS_REGION', 'unknown'),
            'function_name': context.function_name if context else 'local',
            'function_version': context.function_version if context else '1'
        })
    }
    
    return response

def health_check(event, context):
    """
    Health check function for monitoring
    """
    return {
        'statusCode': 200,
        'body': json.dumps({
            'status': 'healthy',
            'timestamp': datetime.datetime.now().isoformat()
        })
    }

# Additional utility functions
def get_environment_info():
    """Get environment information"""
    return {
        'aws_region': os.getenv('AWS_REGION'),
        'function_name': os.getenv('AWS_LAMBDA_FUNCTION_NAME'),
        'function_version': os.getenv('AWS_LAMBDA_FUNCTION_VERSION'),
        'memory_limit': os.getenv('AWS_LAMBDA_FUNCTION_MEMORY_SIZE'),
        'log_group': os.getenv('AWS_LAMBDA_LOG_GROUP_NAME'),
        'log_stream': os.getenv('AWS_LAMBDA_LOG_STREAM_NAME')
    }

if __name__ == "__main__":
    # For local testing
    test_event = {
        'httpMethod': 'GET',
        'path': '/test'
    }
    
    print("Testing Lambda function locally...")
    result = lambda_handler(test_event, None)
    print(json.dumps(result, indent=2))
