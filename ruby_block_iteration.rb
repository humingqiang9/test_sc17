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