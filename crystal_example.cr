# Crystal 代码示例 - 使用 Shard 包管理器
require "http/client"

# 定义一个简单的 HTTP 客户端类
class HttpClient
  def self.get(url : String)
    response = HTTP::Client.get(url)
    puts "状态码: #{response.status_code}"
    puts "响应内容长度: #{response.body.size} 字节"
    response.body[0..100]
  end
end

# 主程序入口
if __FILE__ == $PROGRAM_NAME
  puts "开始获取网页内容..."
  url = "https://example.com"
  
  begin
    content = HttpClient.get(url)
    puts "前100个字符: #{content}"
  rescue e : Exception
    puts "发生错误: #{e.message}"
  end
end
