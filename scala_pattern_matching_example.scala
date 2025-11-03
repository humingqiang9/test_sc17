object PatternMatchingExample {
  def matchExample(value: Any): String = value match {
    case i: Int if i < 0 => "Negative integer"
    case 0 => "Zero"
    case i: Int if i > 0 => "Positive integer"
    case s: String if s.isEmpty => "Empty string"
    case s: String => s"Non-empty string: $s"
    case true => "Boolean true"
    case false => "Boolean false"
    case null => "Null value"
    case _ => "Unknown type"
  }

  def main(args: Array[String]): Unit = {
    println(matchExample(-5))        // Negative integer
    println(matchExample(0))         // Zero
    println(matchExample(10))        // Positive integer
    println(matchExample(""))        // Empty string
    println(matchExample("Hello"))   // Non-empty string: Hello
    println(matchExample(true))      // Boolean true
    println(matchExample(false))     // Boolean false
    println(matchExample(null))      // Null value
    println(matchExample(List(1,2,3))) // Unknown type
  }
}