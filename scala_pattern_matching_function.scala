object PatternMatchingExample {
  def describeValue(x: Any): String = x match {
    case 0 => "Zero"
    case i: Int if i < 0 => s"Negative integer: $i"
    case i: Int => s"Positive integer: $i"
    case s: String if s.isEmpty => "Empty string"
    case s: String => s"String: $s"
    case _: List[_] => "A list"
    case _: Double => s"Double value"
    case _ => "Unknown type"
  }

  def main(args: Array[String]): Unit = {
    println(describeValue(42))
    println(describeValue(-5))
    println(describeValue(0))
    println(describeValue("Hello"))
    println(describeValue(""))
    println(describeValue(List(1, 2, 3)))
    println(describeValue(3.14))
    println(describeValue(true))
  }
}