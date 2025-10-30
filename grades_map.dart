import 'dart:io';
import 'dart:math';

void main() {
  // Crear un Map para almacenar calificaciones
  Map<String, double> calificaciones = {
    'Matemáticas': 95.5,
    'Español': 87.0,
    'Ciencias': 92.3,
    'Historia': 88.7,
    'Inglés': 90.1,
    'Arte': 94.2,
    'Educación Física': 85.6,
    'Química': 89.8,
    'Física': 91.4,
    'Biología': 86.9
  };

  // Mostrar las calificaciones
  print('Calificaciones almacenadas:');
  calificaciones.forEach((materia, calificacion) {
    print('$materia: $calificacion');
  });

  // Generar un nombre de archivo aleatorio
  String randomFileName = generateRandomFileName();
  
  // Guardar el Map en un archivo
  File file = File(randomFileName);
  StringBuffer content = StringBuffer();
  
  content.writeln('Calificaciones:');
  calificaciones.forEach((materia, calificacion) {
    content.writeln('$materia: $calificacion');
  });
  
  file.writeAsStringSync(content.toString());
  
  print('\nArchivo guardado como: $randomFileName');
}

String generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  final random = Random();
  String fileName = 'calificaciones_';
  
  // Generar una cadena aleatoria de 10 caracteres
  for (int i = 0; i < 10; i++) {
    fileName += chars[random.nextInt(chars.length)];
  }
  
  fileName += '.txt';
  return fileName;
}