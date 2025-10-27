// Rust所有权概念演示
fn main() {
    // 1. 基本所有权转移
    let s1 = String::from("hello");
    let s2 = s1; // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1); // 这行会报错，因为s1的所有权已经转移
    println!("s2: {}", s2);

    // 2. 函数中的所有权转移
    let s3 = String::from("world");
    take_ownership(s3); // s3的所有权转移到函数内部
    // println!("{}", s3); // 这行会报错，因为s3的所有权已经转移

    let x = 5;
    make_copy(x); // 对于Copy类型的值，会进行复制而不是移动
    println!("x is still available: {}", x); // x仍然可用

    // 3. 返回值的所有权转移
    let s4 = gives_ownership(); // 函数返回值的所有权转移给s4
    let s5 = String::from("test");
    let s6 = takes_and_gives_back(s5); // s5的所有权转移给函数，然后返回值的所有权转移给s6
    println!("s4: {}, s6: {}", s4, s6);
    
    // 4. 引用和借用
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // 使用引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len); // s7仍然可用
    
    // 5. 可变引用
    let mut s8 = String::from("hello");
    change(&mut s8); // 使用可变引用
    println!("s8 after change: {}", s8);
}

// 函数获取所有权
fn take_ownership(some_string: String) {
    println!("some_string: {}", some_string);
    // some_string在这里离开作用域，值被丢弃
}

// Copy类型的值会被复制，而不是移动
fn make_copy(some_integer: i32) {
    println!("some_integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为是Copy类型，所以没有特殊操作
}

// 函数返回值的所有权转移
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string // 返回值的所有权转移给调用者
}

// 接收和返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 接收所有权，然后返回给调用者
}

// 使用引用计算长度，不转移所有权
fn calculate_length(s: &String) -> usize {
    s.len()
    // s是引用，不拥有值的所有权，所以不会在离开作用域时被丢弃
}

// 使用可变引用修改字符串
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}