class MagicClass:
    """
    A Python class demonstrating magic methods (dunder methods)
    equivalent to PHP's magic methods
    """
    
    def __init__(self):
        self._properties = {}
    
    def __setattr__(self, name, value):
        """Magic method equivalent to PHP's __set"""
        if name.startswith('_'):
            # Allow setting private attributes normally
            super().__setattr__(name, value)
        else:
            print(f"Setting property '{name}' to '{value}'")
            if not hasattr(self, '_properties'):
                super().__setattr__('_properties', {})
            self._properties[name] = value
    
    def __getattr__(self, name):
        """Magic method equivalent to PHP's __get"""
        print(f"Getting property '{name}'")
        if hasattr(self, '_properties') and name in self._properties:
            return self._properties[name]
        raise AttributeError(f"'{type(self).__name__}' object has no attribute '{name}'")
    
    def __delattr__(self, name):
        """Magic method equivalent to PHP's __unset"""
        print(f"Unsetting property '{name}'")
        if hasattr(self, '_properties') and name in self._properties:
            del self._properties[name]
        else:
            super().__delattr__(name)
    
    def __str__(self):
        """Magic method equivalent to PHP's __toString"""
        if hasattr(self, '_properties'):
            return f"MagicClass instance with properties: {', '.join(self._properties.keys())}"
        return "MagicClass instance with no properties"
    
    def __call__(self, *args, **kwargs):
        """Magic method equivalent to PHP's __invoke"""
        print(f"Object called with args: {args}, kwargs: {kwargs}")
        return f"Called with: {args}, {kwargs}"
    
    def __contains__(self, key):
        """Magic method to check if property exists"""
        print(f"Checking if property '{key}' is set")
        return hasattr(self, '_properties') and key in self._properties
    
    def __len__(self):
        """Magic method to get number of properties"""
        if hasattr(self, '_properties'):
            return len(self._properties)
        return 0
    
    def __iter__(self):
        """Magic method to make object iterable"""
        if hasattr(self, '_properties'):
            return iter(self._properties.items())
        return iter([])
    
    def __getitem__(self, key):
        """Magic method to access properties like dictionary"""
        if hasattr(self, '_properties') and key in self._properties:
            return self._properties[key]
        raise KeyError(key)
    
    def __setitem__(self, key, value):
        """Magic method to set properties like dictionary"""
        print(f"Setting item '{key}' to '{value}'")
        if not hasattr(self, '_properties'):
            super().__setattr__('_properties', {})
        self._properties[key] = value
    
    def __delitem__(self, key):
        """Magic method to delete properties like dictionary"""
        print(f"Deleting item '{key}'")
        if hasattr(self, '_properties') and key in self._properties:
            del self._properties[key]
        else:
            raise KeyError(key)
    
    def __enter__(self):
        """Magic method for context manager entry"""
        print("Entering context")
        return self
    
    def __exit__(self, exc_type, exc_val, exc_tb):
        """Magic method for context manager exit"""
        print("Exiting context")
        return False
    
    def __copy__(self):
        """Magic method for shallow copy"""
        print("Creating shallow copy")
        new_obj = type(self)()
        new_obj._properties = self._properties.copy()
        return new_obj
    
    def __deepcopy__(self, memo):
        """Magic method for deep copy"""
        print("Creating deep copy")
        import copy
        new_obj = type(self)()
        new_obj._properties = copy.deepcopy(self._properties, memo)
        return new_obj


# Example usage:
if __name__ == "__main__":
    obj = MagicClass()
    
    # Using __setattr__ magic method
    obj.name = "John Doe"
    obj.age = 30
    
    # Using __getattr__ magic method
    print(obj.name)
    print(obj.age)
    
    # Using __contains__ magic method
    print("name" in obj)
    print("height" in obj)
    
    # Using __str__ magic method
    print(obj)
    
    # Using __call__ magic method
    obj("test parameter", extra="value")
    
    # Using __len__ magic method
    print(f"Length: {len(obj)}")
    
    # Using __getitem__ and __setitem__ magic methods
    obj["city"] = "New York"
    print(obj["city"])
    
    # Using __iter__ magic method
    for key, value in obj:
        print(f"{key}: {value}")
    
    # Using context manager
    with obj as o:
        o.description = "Inside context"
        print(o.description)
    
    # Using copy methods
    import copy
    shallow_copy = copy.copy(obj)
    deep_copy = copy.deepcopy(obj)
    
    print("Shallow copy:", shallow_copy)
    print("Deep copy:", deep_copy)