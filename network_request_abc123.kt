import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import kotlin.system.exitProcess

/**
 * 使用Kotlin协程发起网络请求的示例
 */
class NetworkRequestWithCoroutines {
    
    /**
     * 使用协程发起GET请求
     */
    suspend fun makeGetRequest(url: String): String = withContext(Dispatchers.IO) {
        try {
            val connection = URL(url).openConnection() as HttpURLConnection
            connection.requestMethod = "GET"
            connection.setRequestProperty("User-Agent", "Kotlin App")
            
            val response = StringBuilder()
            BufferedReader(InputStreamReader(connection.inputStream)).use { reader ->
                var line: String?
                while (reader.readLine().also { line = it } != null) {
                    response.append(line)
                }
            }
            
            connection.disconnect()
            response.toString()
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
    
    /**
     * 使用协程发起多个并发请求
     */
    suspend fun makeConcurrentRequests() {
        println("发起并发网络请求...")
        
        val urls = listOf(
            "https://httpbin.org/get",
            "https://jsonplaceholder.typicode.com/posts/1",
            "https://api.github.com/users/octocat"
        )
        
        // 使用async发起并发请求
        val deferredResults = urls.map { url ->
            async { makeGetRequest(url) }
        }
        
        // 等待所有请求完成
        deferredResults.awaitAll().forEachIndexed { index, result ->
            println("请求 $index 结果: ${result.take(200)}...") // 只显示前200个字符
        }
    }
    
    /**
     * 演示协程的取消功能
     */
    suspend fun cancellableRequest() {
        println("\n演示可取消的网络请求...")
        
        val job = launch {
            repeat(10) { i ->
                println("执行任务 $i...")
                delay(1000) // 模拟长时间运行的任务
            }
        }
        
        delay(3000) // 等待3秒
        println("取消任务...")
        job.cancel() // 取消协程
        println("任务已取消")
    }
}

/**
 * 主函数
 */
fun main() = runBlocking {
    val networkRequest = NetworkRequestWithCoroutines()
    
    try {
        // 发起单个网络请求
        println("发起单个网络请求...")
        val result = networkRequest.makeGetRequest("https://httpbin.org/get")
        println("单个请求结果: ${result.take(100)}...")
        
        println("\n" + "=".repeat(50))
        
        // 发起并发请求
        networkRequest.makeConcurrentRequests()
        
        println("\n" + "=".repeat(50))
        
        // 演示取消功能
        networkRequest.cancellableRequest()
        
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    }
    
    println("\n程序执行完成")
}