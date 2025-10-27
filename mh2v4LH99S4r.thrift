namespace java com.example.thrift
namespace cpp example
namespace py example

struct Product {
  1: i32 id,
  2: string name,
  3: string description,
  4: double price,
  5: i32 quantity,
  6: bool in_stock,
  7: string category,
  8: list<string> tags,
  9: map<string, string> attributes
}