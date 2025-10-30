object PatternMatchingExample {
  def main(args: Array[String]): Unit = {
    val items = List(1, 2, "hello", 3.14, 'a', true)

    items.foreach { item =>
      val result = item match {
        case i: Int => s"Integer: $i"
        case s: String => s"String: $s"
        case d: Double => s"Double: $d"
        case c: Char => s"Character: $c"
        case b: Boolean => s"Boolean: $b"
        case _ => s"Unknown type: $item"
      }
      println(result)
    }
  }
}