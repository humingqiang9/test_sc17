// Groovy closure for filtering a list
def filterClosure = { predicate ->
    return { list ->
        return list.findAll(predicate)
    }
}

// Example usage:
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenFilter = filterClosure { it % 2 == 0 }
def result = evenFilter(numbers)
println "Original list: ${numbers}"
println "Filtered (even numbers): ${result}"

def stringList = ["apple", "banana", "cherry", "date", "elderberry"]
def longStringFilter = filterClosure { it.length() > 5 }
def stringResult = longStringFilter(stringList)
println "Original strings: ${stringList}"
println "Filtered (longer than 5 chars): ${stringResult}"