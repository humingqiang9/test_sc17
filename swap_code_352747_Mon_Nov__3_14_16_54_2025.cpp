#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <ctime>

// 模板函数：交换两个变量的值
template<typename T>
void swap(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名的函数
std::string generateRandomFilename(const std::string& extension = ".txt") {
    // 使用当前时间作为随机数种子
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(100000, 999999);

    // 创建包含时间戳和随机数的文件名
    std::time_t now = std::time(0);
    char* time_str = std::ctime(&now);
    // 移除时间字符串中的非法字符
    std::string clean_time_str = time_str;
    for (auto& c : clean_time_str) {
        if (c == ' ' || c == ':') c = '_';
    }
    clean_time_str.pop_back(); // 移除换行符

    return "swap_code_" + std::to_string(dis(gen)) + "_" + clean_time_str + extension;
}

int main() {
    // 示例：使用模板函数交换不同类型的变量
    int x = 5, y = 10;
    std::cout << "交换前: x = " << x << ", y = " << y << std::endl;
    swap(x, y);
    std::cout << "交换后: x = " << x << ", y = " << y << std::endl;

    double a = 3.14, b = 2.71;
    std::cout << "交换前: a = " << a << ", b = " << b << std::endl;
    swap(a, b);
    std::cout << "交换后: a = " << a << ", b = " << b << std::endl;

    std::string str1 = "Hello", str2 = "World";
    std::cout << "交换前: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    swap(str1, str2);
    std::cout << "交换后: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}
