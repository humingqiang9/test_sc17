# Crystal class for managing a queue
class Crystal
  def initialize
    @queue = [] of String
  end

  # Add an item to the end of the queue
  def enqueue(item : String)
    @queue << item
  end

  # Remove and return the first item from the queue
  def dequeue : String?
    @queue.shift
  end

  # Return the first item without removing it
  def peek : String?
    @queue.first?
  end

  # Check if the queue is empty
  def empty? : Bool
    @queue.empty?
  end

  # Return the size of the queue
  def size : Int32
    @queue.size
  end

  # Clear the queue
  def clear : Nil
    @queue.clear
  end

  # Display the queue contents
  def display : Array(String)
    @queue.dup
  end
end

# Example usage:
# crystal_queue = Crystal.new
# crystal_queue.enqueue("First")
# crystal_queue.enqueue("Second")
# puts crystal_queue.dequeue # => "First"
# puts crystal_queue.peek # => "Second"