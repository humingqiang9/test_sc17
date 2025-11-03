// Rust所有权概念演示

fn main() {
    // 1. 所有权的基本概念
    println!("=== 所有权基本概念 ===");
    
    // 创建一个字符串
    let s1 = String::from("hello");
    println!("s1: {}", s1);
    
    // 将s1的所有权移动到s2 - 这里s1的所有权被转移了
    let s2 = s1;  // s1不再有效，所有权已转移给s2
    // println!("s1: {}", s1);  // 这行代码会报错！因为s1不再有效
    
    println!("s2: {}", s2);
    
    // 2. 函数中的所有权转移
    println!("\n=== 函数中的所有权转移 ===");
    
    let s3 = String::from("world");
    println!("s3在转移前: {}", s3);
    
    take_ownership(s3);  // s3的所有权转移到函数内部
    
    // println!("s3在转移后: {}", s3);  // 这行代码会报错！
    
    let x = 5;
    println!("x在转移前: {}", x);
    
    make_copy(x);  // x是基本类型，实现了Copy trait，所以不会转移所有权
    println!("x在转移后: {}", x);  // 这行代码可以正常运行
    
    // 3. 返回值的所有权
    println!("\n=== 返回值的所有权 ===");
    
    let s4 = gives_ownership();  // 函数返回值的所有权转移给s4
    println!("gives_ownership函数返回的值: {}", s4);
    
    let s5 = String::from("rust");
    println!("s5在转移前: {}", s5);
    
    let s6 = takes_and_gives_back(s5);  // s5的所有权转移给函数，函数再返回所有权给s6
    // println!("s5在转移后: {}", s5);  // 这行代码会报错！
    println!("takes_and_gives_back函数返回的值: {}", s6);
    
    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // 使用引用，不转移所有权
    println!("\"{}\" 的长度是 {}", s7, len);  // s7仍然有效
    
    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    
    let mut s8 = String::from("hello");
    println!("s8 修改前: {}", s8);
    change(&mut s8);  // 使用可变引用修改值
    println!("s8 修改后: {}", s8);
}

// 这个函数获取String的所有权
fn take_ownership(some_string: String) {
    println!("接收所有权的值: {}", some_string);
    // 函数结束时，some_string离开作用域，其内存被释放
}

// 这个函数接收一个Copy类型的值，不会转移所有权
fn make_copy(some_integer: i32) {
    println!("复制的值: {}", some_integer);
    // some_integer离开作用域，但因为i32实现了Copy trait，所以不会发生任何特殊操作
}

// 这个函数返回一个String的所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string  // 返回值的所有权被转移给调用者
}

// 这个函数接收一个String的所有权，然后返回该所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 返回所有权给调用者
}

// 这个函数接收一个字符串引用，不转移所有权
fn calculate_length(s: &String) -> usize {
    s.len()  // 通过引用访问值，不获取所有权
}  // 引用离开作用域，但不释放引用指向的值

// 这个函数接收一个可变引用并修改它指向的值
fn change(some_string: &mut String) {
    some_string.push_str(", world");  // 使用可变引用修改值
}  // 引用离开作用域