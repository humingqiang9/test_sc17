# A simple Crystal macro that generates methods based on an array of method names
macro define_methods(method_names)
  {% for name in method_names %}
    def {{name.id}}
      puts "Method {{name}} called!"
    end
  {% end %}

  # Also generate methods with parameters
  {% for name in method_names %}
    def {{name.id}}_with_args(arg)
      puts "Method {{name}} called with argument: \#{arg}"
    end
  {% end %}
end

# Example class using the macro
class ExampleClass
  define_methods([foo, bar, baz, hello_world, calculate_sum])

  def regular_method
    puts "This is a regular method"
  end
end

# Example usage
example = ExampleClass.new
example.foo
example.bar
example.baz
example.hello_world
example.calculate_sum
example.foo_with_args("test")
example.bar_with_args(42)