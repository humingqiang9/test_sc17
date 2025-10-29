import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    print('Fetching data from: $url');
    
    // 使用Dart内置的HttpClient
    var client = HttpClient();
    var request = await client.getUrl(Uri.parse(url));
    var response = await request.close();
    
    if (response.statusCode == 200) {
      // 读取响应数据
      var responseBody = await response.transform(utf8.decoder).join();
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      
      // 创建文件并写入数据
      File file = File(randomFileName);
      await file.writeAsString(responseBody);
      
      print('Data successfully saved to: $randomFileName');
      client.close();
      return randomFileName;
    } else {
      client.close();
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  } catch (e) {
    print('Error occurred: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '${randomString}_data.dart';
}

/// 使用示例
Future<void> main() async {
  // 示例URL - 您可以替换为任何有效的URL
  String url = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    String fileName = await fetchAndSaveNetworkData(url);
    print('File created: $fileName');
  } catch (e) {
    print('Failed to fetch and save data: $e');
  }
}