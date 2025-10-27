import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 添加一个简单的网络请求示例，使用Kotlin协程
suspend fun makeNetworkRequest(): String {
    // 模拟网络请求 - 在实际应用中，这里会是真实的HTTP请求
    delay(1000) // 模拟网络延迟
    return """
        {
            "status": "success",
            "data": "Sample response from network request",
            "timestamp": "${Date()}"
        }
    """.trimIndent()
}

fun generateRandomFileName(): String {
    val random = Random()
    val chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    val name = StringBuilder()
    for (i in 1..10) {
        name.append(chars[random.nextInt(chars.length)])
    }
    return "${name}.kt"
}

fun main() = runBlocking {
    println("发起网络请求...")
    
    try {
        val response = withTimeout(5000) { // 5秒超时
            makeNetworkRequest()
        }
        
        // 生成随机文件名
        val randomFileName = generateRandomFileName()
        val filePath = "/workspace/$randomFileName"
        
        // 创建包含网络响应内容的Kotlin文件
        val fileContent = """
            // 随机生成的Kotlin文件
            // 网络请求响应内容:
            
            val networkResponse = """
            $response
            """
            
            fun getNetworkResponse(): String {
                return networkResponse
            }
            
            fun main() {
                println("网络响应内容:")
                println(getNetworkResponse())
            }
        """.trimIndent()
        
        // 保存到随机命名的.kt文件
        File(filePath).writeText(fileContent)
        
        println("网络请求完成，响应已保存到: $filePath")
        println("文件内容预览:")
        println(fileContent)
        
    } catch (e: TimeoutCancellationException) {
        println("网络请求超时: ${e.message}")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
    }
}