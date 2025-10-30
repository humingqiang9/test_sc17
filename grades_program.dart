import 'dart:io';
import 'dart:math';
import 'dart:convert';

void main() {
  // Create a Map to store grades
  Map<String, double> grades = {
    'Mathematics': 85.5,
    'Science': 92.0,
    'English': 78.5,
    'History': 88.0,
    'Art': 95.5,
  };

  // Generate a random filename
  String randomFileName = generateRandomFileName();
  
  // Convert the Map to JSON string
  String jsonString = jsonEncode(grades);
  
  // Write the JSON string to the file
  File file = File(randomFileName);
  file.writeAsStringSync(jsonString);
  
  print('Grades stored in: $randomFileName');
  print('Grades: $grades');
}

String generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  String randomString = '';
  
  // Generate a random string of 10 characters
  for (int i = 0; i < 10; i++) {
    randomString += chars[random.nextInt(chars.length)];
  }
  
  return '${randomString}_grades.json';
}