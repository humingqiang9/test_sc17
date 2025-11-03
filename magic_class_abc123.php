<?php

class MagicClass {
    private $properties = [];
    
    // Magic method to set a property
    public function __set($name, $value) {
        echo "Setting property '$name' to '$value'\n";
        $this->properties[$name] = $value;
    }
    
    // Magic method to get a property
    public function __get($name) {
        echo "Getting property '$name'\n";
        if (isset($this->properties[$name])) {
            return $this->properties[$name];
        }
        return null;
    }
    
    // Magic method to check if a property exists
    public function __isset($name) {
        echo "Checking if property '$name' is set\n";
        return isset($this->properties[$name]);
    }
    
    // Magic method to unset a property
    public function __unset($name) {
        echo "Unsetting property '$name'\n";
        unset($this->properties[$name]);
    }
    
    // Magic method called when object is treated as a string
    public function __toString() {
        return "MagicClass instance with properties: " . implode(', ', array_keys($this->properties));
    }
    
    // Magic method called when object is called as a function
    public function __invoke($param) {
        echo "Object invoked with parameter: $param\n";
        return "Invoked with: $param";
    }
    
    // Magic method called when method doesn't exist
    public function __call($name, $arguments) {
        echo "Calling undefined method '$name' with arguments: " . implode(', ', $arguments) . "\n";
    }
    
    // Magic method for static calls to undefined methods
    public static function __callStatic($name, $arguments) {
        echo "Calling undefined static method '$name' with arguments: " . implode(', ', $arguments) . "\n";
    }
    
    // Magic method called during serialization
    public function __sleep() {
        echo "Serializing object\n";
        return array_keys($this->properties);
    }
    
    // Magic method called after unserialization
    public function __wakeup() {
        echo "Unserializing object\n";
        if (!isset($this->properties)) {
            $this->properties = [];
        }
    }
    
    // Magic method called when object is cloned
    public function __clone() {
        echo "Cloning object\n";
        $this->properties = $this->properties; // Copy properties to cloned object
    }
}

// Example usage:
$obj = new MagicClass();

// Using __set magic method
$obj->name = "John Doe";
$obj->age = 30;

// Using __get magic method
echo $obj->name . "\n";
echo $obj->age . "\n";

// Using __isset magic method
var_dump(isset($obj->name));

// Using __unset magic method
unset($obj->age);
var_dump(isset($obj->age));

// Using __toString magic method
echo $obj . "\n";

// Using __invoke magic method
$obj("test parameter");

// Using __call magic method
$obj->undefinedMethod("arg1", "arg2");

// Using __callStatic magic method
MagicClass::undefinedStaticMethod("staticArg1", "staticArg2");

// Serialization example
$serialized = serialize($obj);
$unserialized = unserialize($serialized);

// Cloning example
$clone = clone $obj;