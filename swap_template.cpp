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
    
    // 将代码保存到随机命名的文件中
    std::string filename = generateRandomFilename(".cpp");
    std::ofstream file(filename);
    
    if (file.is_open()) {
        file << "#include <iostream>\n";
        file << "#include <fstream>\n";
        file << "#include <string>\n";
        file << "#include <random>\n";
        file << "#include <ctime>\n\n";
        file << "// 模板函数：交换两个变量的值\n";
        file << "template<typename T>\n";
        file << "void swap(T& a, T& b) {\n";
        file << "    T temp = a;\n";
        file << "    a = b;\n";
        file << "    b = temp;\n";
        file << "}\n\n";
        file << "// 生成随机文件名的函数\n";
        file << "std::string generateRandomFilename(const std::string& extension = \".txt\") {\n";
        file << "    // 使用当前时间作为随机数种子\n";
        file << "    std::random_device rd;\n";
        file << "    std::mt19937 gen(rd());\n";
        file << "    std::uniform_int_distribution<> dis(100000, 999999);\n\n";
        file << "    // 创建包含时间戳和随机数的文件名\n";
        file << "    std::time_t now = std::time(0);\n";
        file << "    char* time_str = std::ctime(&now);\n";
        file << "    // 移除时间字符串中的非法字符\n";
        file << "    std::string clean_time_str = time_str;\n";
        file << "    for (auto& c : clean_time_str) {\n";
        file << "        if (c == ' ' || c == ':') c = '_';\n";
        file << "    }\n";
        file << "    clean_time_str.pop_back(); // 移除换行符\n\n";
        file << "    return \"swap_code_\" + std::to_string(dis(gen)) + \"_\" + clean_time_str + extension;\n";
        file << "}\n\n";
        file << "int main() {\n";
        file << "    // 示例：使用模板函数交换不同类型的变量\n";
        file << "    int x = 5, y = 10;\n";
        file << "    std::cout << \"交换前: x = \" << x << \", y = \" << y << std::endl;\n";
        file << "    swap(x, y);\n";
        file << "    std::cout << \"交换后: x = \" << x << \", y = \" << y << std::endl;\n\n";
        file << "    double a = 3.14, b = 2.71;\n";
        file << "    std::cout << \"交换前: a = \" << a << \", b = \" << b << std::endl;\n";
        file << "    swap(a, b);\n";
        file << "    std::cout << \"交换后: a = \" << a << \", b = \" << b << std::endl;\n\n";
        file << "    std::string str1 = \"Hello\", str2 = \"World\";\n";
        file << "    std::cout << \"交换前: str1 = \" << str1 << \", str2 = \" << str2 << std::endl;\n";
        file << "    swap(str1, str2);\n";
        file << "    std::cout << \"交换后: str1 = \" << str1 << \", str2 = \" << str2 << std::endl;\n";
        file << "    \n";
        file << "    return 0;\n";
        file << "}\n";
        
        file.close();
        std::cout << "\n代码已保存到文件: " << filename << std::endl;
    } else {
        std::cout << "无法创建文件!" << std::endl;
    }
    
    return 0;
}