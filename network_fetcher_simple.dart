import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveData(String url, {String? directory}) async {
  try {
    // 使用HttpClient获取网络数据
    var httpClient = HttpClient();
    var request = await httpClient.getUrl(Uri.parse(url));
    var response = await request.close();
    
    // 检查响应状态
    if (response.statusCode != 200) {
      throw Exception('请求失败: ${response.statusCode}');
    }
    
    // 读取响应数据
    var responseBody = await response.transform(utf8.decoder).join();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 确定保存目录
    String saveDirectory = directory ?? Directory.current.path;
    
    // 创建完整文件路径
    String filePath = '$saveDirectory/$randomFileName.dart';
    
    // 将数据写入文件
    File file = File(filePath);
    await file.writeAsString(responseBody);
    
    print('数据已成功保存到: $filePath');
    
    // 关闭HTTP客户端
    httpClient.close();
    
    return filePath;
  } catch (e) {
    print('获取或保存数据时出错: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  Random random = Random();
  String randomString = '';
  
  // 生成10个字符的随机字符串
  for (int i = 0; i < 10; i++) {
    randomString += chars[random.nextInt(chars.length)];
  }
  
  return randomString;
}

/// 使用示例
void main() async {
  try {
    // 示例：获取一个公共API的数据并保存
    String url = 'https://jsonplaceholder.typicode.com/posts/1';
    String savedFilePath = await fetchAndSaveData(url);
    print('文件保存成功: $savedFilePath');
  } catch (e) {
    print('执行失败: $e');
  }
}