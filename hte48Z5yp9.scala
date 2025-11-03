object RandomPatternMatch {
  def classifyValue(input: Any): String = input match {
    case i: Int if i % 2 == 0 => s"Even integer: $i"
    case i: Int => s"Odd integer: $i"
    case s: String if s.length > 5 => s"Long string: $s"
    case s: String => s"Short string: $s"
    case b: Boolean => if (b) "Boolean true" else "Boolean false"
    case list: List[_] => s"List with ${list.length} elements"
    case _: Array[_] => "Array type"
    case null => "Null value"
    case _ => "Other type"
  }

  def main(args: Array[String]): Unit = {
    println(classifyValue(4))           // Even integer: 4
    println(classifyValue(7))           // Odd integer: 7
    println(classifyValue("Hello"))     // Short string: Hello
    println(classifyValue("Hello World")) // Long string: Hello World
    println(classifyValue(true))        // Boolean true
    println(classifyValue(false))       // Boolean false
    println(classifyValue(List(1,2,3))) // List with 3 elements
    println(classifyValue(Array(1,2,3,4))) // Array type
    println(classifyValue(null))        // Null value
  }
}