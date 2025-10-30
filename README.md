# Kotlin协程网络请求示例

本项目演示如何使用Kotlin协程发起网络请求，并将结果保存到随机命名的.kt文件中。

## 代码说明

`simple_network_request.kt` 文件包含：

1. 一个模拟网络请求的协程函数 `performNetworkRequest()`
2. 一个保存内容到随机命名文件的函数 `saveToFile()`
3. 主函数，使用协程发起网络请求并保存结果

## 核心特性

- 使用 `kotlinx.coroutines` 库进行协程操作
- 使用 `withContext(Dispatchers.IO)` 在IO调度器上执行网络请求
- 生成随机文件名以避免冲突
- 将网络请求结果保存到新的.kt文件中

## 依赖

需要添加以下依赖：
```kotlin
implementation("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.10.1")
```

## 编译和运行

在有完整环境的情况下，可以使用以下命令：

```bash
# 编译
kotlinc -cp $CLASSPATH simple_network_request.kt -include-runtime -d network_request.jar

# 运行
java -jar network_request.jar
```

## 实际网络请求示例

如果需要进行真实的网络请求，可以使用以下代码：

```kotlin
import kotlinx.coroutines.*
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.http.HttpResponse
import java.net.URI

suspend fun realNetworkRequest(url: String): String = withContext(Dispatchers.IO) {
    val client = HttpClient.newHttpClient()
    val request = HttpRequest.newBuilder()
        .uri(URI(url))
        .build()
    
    val response = client.send(request, HttpResponse.BodyHandlers.ofString())
    response.body()
}
```

## 文件生成

程序运行后会生成一个随机命名的.kt文件，例如：
- `RandomFile_1234567890_123.kt`

该文件包含网络请求的结果和相关代码。