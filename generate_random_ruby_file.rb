#!/usr/bin/env ruby

# Generate a random filename with .rb extension
def generate_random_filename
  chars = ('a'..'z').to_a + ('A'..'Z').to_a + ('0'..'9').to_a
  filename = (1..10).map{ chars.sample }.join
  filename + '.rb'
end

# Ruby code that demonstrates iterating through an array with blocks
ruby_code = <<~RUBY
  #!/usr/bin/env ruby

  # Create an example array
  array = [1, 2, 3, 4, 5, "hello", "world"]

  puts "Original array: #{array}"

  puts "\nUsing each block to iterate through array:"
  array.each do |element|
    puts "Element: #{element}"
  end

  puts "\nUsing each block with a different syntax:"
  array.each { |element| puts "Item: #{element}" }

  puts "\nUsing each_with_index to get both index and element:"
  array.each_with_index do |element, index|
    puts "Index: #{index}, Element: #{element}"
  end

  puts "\nUsing map to transform elements:"
  doubled_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num * 2 }
  puts "Doubled numbers: #{doubled_numbers}"
RUBY

# Generate a random filename
random_filename = generate_random_filename

# Write the Ruby code to the randomly named file
File.open(random_filename, 'w') do |file|
  file.write(ruby_code)
end

puts "Ruby code with block iteration saved to: #{random_filename}"