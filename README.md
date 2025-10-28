# Kotlin协程网络请求示例

本项目演示如何使用Kotlin协程发起网络请求，并将响应保存到随机命名的.kt文件中。

## 代码说明

`network_request_example.kt` 文件包含以下功能：

1. 使用Kotlin协程发起网络请求（模拟）
2. 生成随机文件名
3. 将网络响应保存到随机命名的.kt文件中

## 代码结构

```kotlin
import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun fetchNetworkData(): String {
    // 在实际应用中，这里会是真正的网络请求
    // 为了演示，我们返回一个模拟的JSON响应
    delay(1000) // 模拟网络延迟
    return """{
    "message": "Hello from network request!",
    "timestamp": "${System.currentTimeMillis()}",
    "status": "success"
}"""
}

// 主函数
suspend fun main() {
    println("开始发起网络请求...")
    
    try {
        // 使用协程发起网络请求
        val response = withContext(Dispatchers.IO) {
            fetchNetworkData()
        }
        
        // 生成随机文件名
        val randomFileName = "network_response_${UUID.randomUUID()}.kt"
        val file = File(randomFileName)
        
        // 将响应内容写入随机命名的.kt文件
        file.writeText("""// Network response saved at: ${java.util.Date()}

/* 
 * 网络请求响应内容:
 * $response
 */

// 响应数据的变量定义
val networkResponse = \"\"\"
$response
\"\"\".trim()

// 你可以在这里使用networkResponse变量进行后续处理
fun processNetworkResponse(): String {
    return networkResponse
}

fun main() {
    println("处理网络响应...")
    val result = processNetworkResponse()
    println("响应内容: \$result")
}
""")
        
        println("网络请求成功！响应已保存到文件: $randomFileName")
        println("\n文件内容预览:")
        println("=".repeat(50))
        println(file.readText())
        println("=".repeat(50))
        
        println("\n文件列表:")
        File(".").listFiles { file -> file.extension == "kt" }?.forEach { file ->
            println("- ${file.name} (${file.length()} bytes)")
        }
        
    } catch (e: Exception) {
        println("请求处理失败: ${e.message}")
        e.printStackTrace()
    }
}
```

## 实际网络请求实现

如果要实现真正的网络请求，你需要添加以下依赖：

### Gradle (Kotlin DSL)
```kotlin
dependencies {
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.6.4")
    implementation("io.ktor:ktor-client-core:2.3.0")
    implementation("io.ktor:ktor-client-cio:2.3.0")
}
```

### Maven
```xml
<dependencies>
    <dependency>
        <groupId>org.jetbrains.kotlinx</groupId>
        <artifactId>kotlinx-coroutines-core</artifactId>
        <version>1.6.4</version>
    </dependency>
    <dependency>
        <groupId>io.ktor</groupId>
        <artifactId>ktor-client-core</artifactId>
        <version>2.3.0</version>
    </dependency>
    <dependency>
        <groupId>io.ktor</groupId>
        <artifactId>ktor-client-cio</artifactId>
        <version>2.3.0</version>
    </dependency>
</dependencies>
```

### 真实网络请求代码示例
```kotlin
import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import java.util.*

fun main() = runBlocking {
    // 创建HTTP客户端
    val client = HttpClient {
        expectSuccess = true
    }

    try {
        // 使用协程发起网络请求
        val response = withContext(Dispatchers.IO) {
            client.get("https://httpbin.org/json").bodyAsText()
        }

        // 生成随机文件名
        val randomFileName = "network_response_${UUID.randomUUID()}.kt"
        val file = File(randomFileName)

        // 将响应内容写入随机命名的.kt文件
        file.writeText("// Network response saved at: ${Date()}\n\nval networkResponse = \"\"\"$response\"\"\"")

        println("网络请求成功！响应已保存到文件: $randomFileName")

    } catch (e: Exception) {
        println("网络请求失败: ${e.message}")
        e.printStackTrace()
    } finally {
        client.close()
    }
}
```

## 编译和运行

要编译和运行此项目，你需要：

1. 安装Kotlin
2. 编译：`kotlinc -cp ".:$(find /usr/share/kotlin/lib -name '*.jar' | tr '\n' ':')" network_request_example.kt -include-runtime -d network_request.jar`
3. 运行：`kotlin -cp network_request.jar MainKt`

## 文件输出

程序执行后会生成一个类似 `network_response_[UUID].kt` 的文件，其中包含网络响应数据。

## 协程优势

- 非阻塞：协程不会阻塞主线程
- 轻量级：比线程更轻量，可以创建大量协程
- 结构化并发：通过`runBlocking`、`withContext`等实现结构化并发
- 错误处理：使用try-catch可以捕获协程中的异常