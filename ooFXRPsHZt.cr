macro generate_math_methods(numbers)
  {% for num in numbers %}
    def square_{{num.id}}
      {{num}} * {{num}}
    end

    def double_{{num.id}}
      {{num}} * 2
    end

    def is_{{num.id}}_even
      ({{num}} % 2) == 0
    end
  {% end %}
end

class MathOperations
  generate_math_methods([one, two, three, four, five])

  # Generate string methods too
  macro generate_string_methods(method_names)
    {% for name in method_names %}
      def {{name.id}}_string
        "String from {{name}}"
      end
    {% end %}

  generate_string_methods([hello, world, crystal])
end
