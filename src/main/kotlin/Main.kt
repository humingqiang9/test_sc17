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
        println("文件内容预览:")
        println(file.readText())

    } catch (e: Exception) {
        println("网络请求失败: ${e.message}")
        e.printStackTrace()
    } finally {
        client.close()
    }
}