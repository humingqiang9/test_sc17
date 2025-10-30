# This is a simple Crystal application that demonstrates using shards
require "json"

# A simple example that uses the JSON module from the standard library
person = {
  "name" => "Crystal Developer",
  "language" => "Crystal",
  "package_manager" => "Shards"
}

puts "Hello from Crystal!"
puts "Using Shards package manager to manage dependencies"
puts "Sample data as JSON: #{person.to_json}"

# If you add external dependencies in shard.yml, you would require them like:
# require "dependency_name"