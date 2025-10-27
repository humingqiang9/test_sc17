// F# program to process a list of numbers

// Function to calculate the sum of a list
let sumList lst = List.sum lst

// Function to calculate the average of a list
let averageList lst = 
    if List.isEmpty lst then 0.0
    else (float (sumList lst)) / (float (List.length lst))

// Function to find the maximum value in a list
let maxList lst = 
    if List.isEmpty lst then None
    else Some (List.max lst)

// Function to find the minimum value in a list
let minList lst = 
    if List.isEmpty lst then None
    else Some (List.min lst)

// Function to square each number in the list
let squareList lst = List.map (fun x -> x * x) lst

// Function to filter out negative numbers
let positiveOnly lst = List.filter (fun x -> x >= 0) lst

// Sample list of numbers to process
let numbers = [1; 2; 3; 4; 5; -2; 8; -1; 10]

// Process the list
let sum = sumList numbers
let avg = averageList numbers
let max = maxList numbers
let min = minList numbers
let squared = squareList numbers
let positives = positiveOnly numbers

// Print the results
printfn "Original list: %A" numbers
printfn "Sum: %d" sum
printfn "Average: %.2f" avg
printfn "Max: %A" max
printfn "Min: %A" min
printfn "Squared list: %A" squared
printfn "Positive numbers only: %A" positives

// Additional processing: find even numbers
let evens = List.filter (fun x -> x % 2 = 0) numbers
printfn "Even numbers: %A" evens

// Additional processing: calculate product of all numbers
let product = List.fold (*) 1 numbers
printfn "Product of all numbers: %d" product