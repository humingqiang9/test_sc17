import redis

def set_redis_key_value():
    """
    Connects to Redis and sets a key-value pair
    """
    try:
        # Connect to Redis (default host is localhost, port 6379)
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        
        # Set a key-value pair
        key = "my_key"
        value = "my_value"
        
        r.set(key, value)
        print(f"Set key '{key}' with value '{value}' in Redis")
        
        # Verify the value was set
        retrieved_value = r.get(key)
        print(f"Retrieved value for key '{key}': {retrieved_value}")
        
        return True
        
    except redis.ConnectionError:
        print("Could not connect to Redis. Please make sure Redis server is running.")
        return False
    except Exception as e:
        print(f"An error occurred: {e}")
        return False

if __name__ == "__main__":
    set_redis_key_value()