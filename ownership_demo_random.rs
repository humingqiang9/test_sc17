// Rust所有权概念演示

fn main() {
    // 基本所有权示例
    println!("=== 基本所有权示例 ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1); // 这行会报错，因为s1的所有权已经转移
    println!("s2: {}", s2);

    // 函数所有权转移示例
    println!("\n=== 函数所有权转移示例 ===");
    let s3 = String::from("world");
    takes_ownership(s3); // s3的所有权转移到函数内
    // println!("{}", s3); // 这行会报错，因为s3的所有权已经转移
    
    let x = 5;
    makes_copy(x); // 对于Copy类型的值，会进行复制而非移动
    println!("x is still available: {}", x); // x仍然可用

    // 返回值所有权示例
    println!("\n=== 返回值所有权示例 ===");
    let s4 = gives_ownership(); // 函数返回所有权
    let s5 = String::from("rust");
    let s6 = takes_and_gives_back(s5); // 传入所有权并返回所有权
    println!("s4: {}, s6: {}", s4, s6);

    // 引用和借用示例
    println!("\n=== 引用和借用示例 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // 传入引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len); // s7仍然有效

    // 可变引用示例
    println!("\n=== 可变引用示例 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8); // 传入可变引用
    println!("After change: {}", s8);
}

// 函数获取所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，值被丢弃
}

// 函数进行复制（适用于实现了Copy trait的类型）
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为i32实现了Copy，所以只是复制
}

// 函数返回所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // 返回String的所有权
}

// 函数接收并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 返回传入的String的所有权
}

// 使用引用计算长度，不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len() // 返回字符串长度，s是引用，不拥有所有权
}

// 修改可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}