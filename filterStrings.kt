fun filterStrings(list: List<String>, prefix: String): List<String> {
    return list.filter { it.startsWith(prefix) }
}

fun main() {
    val strings = listOf("apple", "banana", "apricot", "cherry", "avocado")
    val filtered = filterStrings(strings, "a")
    println(filtered)
}