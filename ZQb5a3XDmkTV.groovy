filterClosure = { list, condition -> list.findAll(condition) }

// Example usage:
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
evenNumbers = filterClosure(numbers) { it % 2 == 0 }
println "Original list: ${numbers}"
println "Even numbers: ${evenNumbers}"

// Another example - filter strings by length
words = ["apple", "banana", "cat", "dog", "elephant"]
longWords = filterClosure(words) { it.length() > 4 }
println "Words with length > 4: ${longWords}"
