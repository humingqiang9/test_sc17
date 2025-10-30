import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun fetchDataFromNetwork(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(2000)
        // 模拟返回的数据
        """
        {
            "status": "success",
            "data": {
                "message": "Hello from network request!",
                "timestamp": "${System.currentTimeMillis()}",
                "id": "${UUID.randomUUID()}"
            }
        }
        """.trimIndent()
    }
}

// 保存数据到随机命名的.kt文件
fun saveDataToRandomFile(data: String) {
    val randomFileName = "RandomFile_${System.currentTimeMillis()}.kt"
    val file = File(randomFileName)
    
    file.writeText(
        """
        // 随机生成的Kotlin文件
        // 生成时间: ${Date()}
        
        object NetworkData {
            const val RESPONSE = ${data.replace("\n", "\\n")}
        }
        
        fun main() {
            println("从网络获取的数据:")
            println(NetworkData.RESPONSE)
        }
        """.trimIndent()
    )
    
    println("数据已保存到文件: $randomFileName")
}

// 主函数演示协程网络请求
suspend fun main() {
    println("开始发起网络请求...")
    
    try {
        val result = fetchDataFromNetwork()
        println("网络请求完成，收到数据:")
        println(result)
        
        saveDataToRandomFile(result)
        
        println("执行完成!")
    } catch (e: Exception) {
        println("请求失败: ${e.message}")
    }
}