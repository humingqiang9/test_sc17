# Julia script for basic array operations

# Function to calculate sum of an array
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of an array
function calculate_mean(arr)
    return sum(arr) / length(arr)
end

# Example usage
println("Basic Array Operations in Julia")

# Create a sample array
sample_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
println("Sample array: ", sample_array)

# Calculate and display sum
array_sum = calculate_sum(sample_array)
println("Sum of array: ", array_sum)

# Calculate and display mean
array_mean = calculate_mean(sample_array)
println("Mean of array: ", array_mean)

# Additional examples with different arrays
println("\nMore examples:")

# Array with floating point numbers
float_array = [1.5, 2.7, 3.2, 4.8, 5.1]
println("Float array: ", float_array)
println("Sum: ", calculate_sum(float_array))
println("Mean: ", calculate_mean(float_array))

# Random array
random_array = rand(1:100, 10)  # 10 random integers between 1 and 100
println("Random array: ", random_array)
println("Sum: ", calculate_sum(random_array))
println("Mean: ", calculate_mean(random_array))