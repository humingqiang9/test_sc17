proc printMultiplicationTable(size: int) =
  ## Prints a multiplication table of the given size
  # Print header
  stdout.write "   |"
  for i in 1..size:
    stdout.write align($i, 4)
  stdout.write "\n"
  stdout.write "---|"
  for i in 1..size:
    stdout.write "----"
  stdout.write "\n"
  
  # Print rows
  for i in 1..size:
    stdout.write align($i, 3) & "|"
    for j in 1..size:
      stdout.write align($(i * j), 4)
    stdout.write "\n"

# Example usage
printMultiplicationTable(10)