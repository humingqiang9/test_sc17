import 'dart:io';
import 'dart:math';

void main() {
  // Creamos un Map para almacenar calificaciones
  Map<String, double> calificaciones = {
    'Matemáticas': 8.5,
    'Español': 9.0,
    'Ciencias': 7.8,
    'Historia': 8.2,
    'Inglés': 9.5,
  };

  // Generamos un nombre de archivo aleatorio
  String nombreArchivo = generarNombreAleatorio();

  // Guardamos el Map en un archivo
  guardarCalificacionesEnArchivo(calificaciones, nombreArchivo);

  print('Calificaciones guardadas en: $nombreArchivo');
}

String generarNombreAleatorio() {
  Random random = Random();
  String letras = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
  String numeros = '0123456789';
  String caracteres = letras + numeros;
  
  String nombre = 'calificaciones_';
  for (int i = 0; i < 8; i++) {
    nombre += caracteres[random.nextInt(caracteres.length)];
  }
  nombre += '.txt';
  
  return nombre;
}

void guardarCalificacionesEnArchivo(Map<String, double> calificaciones, String nombreArchivo) {
  File archivo = File(nombreArchivo);
  
  // Convertimos el Map a una representación de texto
  StringBuffer contenido = StringBuffer();
  calificaciones.forEach((asignatura, calificacion) {
    contenido.writeln('$asignatura: $calificacion');
  });
  
  archivo.writeAsStringSync(contenido.toString());
}