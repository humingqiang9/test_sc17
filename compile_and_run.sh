#!/bin/bash

# 检查Kotlin编译器是否已安装
if ! command -v kotlinc &> /dev/null; then
    echo "Kotlin编译器未找到。请先安装Kotlin。"
    echo "在Debian/Ubuntu系统上，可以使用: sudo apt install kotlin"
    exit 1
fi

# 编译Kotlin文件
echo "编译Kotlin文件..."
kotlinc -cp ".:$(find /usr/share/kotlin/lib -name '*.jar' | tr '\n' ':')" network_request_example.kt -include-runtime -d network_request.jar

if [ $? -eq 0 ]; then
    echo "编译成功！"
    echo "运行程序..."
    kotlin -cp network_request.jar MainKt
else
    echo "编译失败！"
fi