import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 网络请求模拟函数
suspend fun performNetworkRequest(): String {
    println("发起网络请求...")
    
    // 模拟网络延迟
    delay(1000)
    
    // 返回模拟的响应数据
    return """
        {
            "status": "success",
            "data": {
                "message": "Hello from network request",
                "timestamp": "${System.currentTimeMillis()}",
                "randomValue": ${Random().nextInt(1000)}
            }
        }
    """.trimIndent()
}

// 保存内容到随机命名的文件
fun saveToFile(content: String): String {
    val randomFileName = "RandomFile_${System.currentTimeMillis()}.kt"
    val file = File(randomFileName)
    
    file.writeText(content)
    println("内容已保存到文件: $randomFileName")
    
    return randomFileName
}

fun main() = runBlocking {
    println("开始执行网络请求...")
    
    // 使用协程发起网络请求
    val response = withContext(Dispatchers.IO) {
        performNetworkRequest()
    }
    
    println("网络请求完成，响应内容：")
    println(response)
    
    // 生成包含网络请求代码的Kotlin文件内容
    val fileContent = """
        // 随机生成的Kotlin文件 - ${Date()}
        
        import kotlinx.coroutines.*
        
        // 网络请求响应数据
        val networkResponse = """${'"'}$response"""${'"'}
        
        fun printNetworkResponse() {
            println("网络请求响应:")
            println(networkResponse)
        }
        
        suspend fun anotherNetworkCall() {
            println("执行另一个协程网络请求...")
            delay(500) // 模拟异步操作
            println("另一个请求完成")
        }
        
        fun main() = runBlocking {
            printNetworkResponse()
            anotherNetworkCall()
        }
    """.trimIndent()
    
    // 保存到随机命名的.kt文件
    val fileName = saveToFile(fileContent)
    println("成功创建文件: $fileName")
}