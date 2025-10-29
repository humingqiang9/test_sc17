// Rust 所有权概念演示

fn main() {
    // 1. 基本所有权示例
    println!("=== 基本所有权示例 ===");
    {
        let s1 = String::from("hello");  // s1 拥有这个字符串
        let s2 = s1;  // s1 的值被移动到 s2，s1 不再有效
        // println!("{}", s1);  // 这行会报错，因为 s1 已经被移动了
        println!("s2 = {}", s2);
    }  // s2 在这里被丢弃

    // 2. 函数中的所有权转移
    println!("\n=== 函数中的所有权转移 ===");
    let s3 = String::from("world");
    takes_ownership(s3);  // s3 的所有权被转移到函数中
    // println!("{}", s3);  // 这行会报错，因为 s3 已经不再有效

    let x = 5;
    makes_copy(x);  // i32 实现了 Copy trait，所以这里是复制而不是移动
    println!("x is still valid: {}", x);  // 这行可以正常工作

    // 3. 返回值和所有权
    println!("\n=== 返回值和所有权 ===");
    let s4 = gives_ownership();  // 函数返回所有权给 s4
    let s5 = String::from("test");
    let s6 = takes_and_gives_back(s5);  // 转移 s5 的所有权，并返回所有权给 s6
    println!("s4 = {}, s6 = {}", s4, s6);

    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // 传递 s7 的引用，而不是转移所有权
    println!("The length of '{}' is {}.", s7, len);  // s7 仍然有效

    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8);  // 传递可变引用
    println!("After change: {}", s8);

    // 6. 悬垂引用示例（注释掉，因为这会产生编译错误）
    // println!("\n=== 悬垂引用（将导致编译错误）===");
    // let reference_to_nothing = dangle();  // 这会导致编译错误
}

// 函数获取所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string 在这里被丢弃
}

// 函数进行复制（适用于实现了 Copy trait 的类型）
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer 在这里被复制，原始值仍然有效
}

// 函数返回所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string  // 返回所有权给调用者
}

// 函数接收并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 返回所有权给调用者
}

// 使用引用计算长度（不获取所有权）
fn calculate_length(s: &String) -> usize {
    s.len()  // s 是引用，不拥有值，所以不会在函数结束时被丢弃
}

// 修改可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}

// 尝试返回悬垂引用（这将导致编译错误）
// fn dangle() -> &String {
//     let s = String::from("hello");
//     &s  // s 在函数结束时被释放，返回指向已释放内存的引用
// }  // 这会产生编译错误

// 正确的版本是返回 String 而不是引用
fn no_dangle() -> String {
    let s = String::from("hello");
    s  // 返回所有权而不是引用
}