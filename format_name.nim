import std/[strutils, random, os]

# Inicializar generador de números aleatorios
randomize()

# Función para formatear el nombre completo
proc formatFullName(firstName, lastName: string): string =
  result = firstName.capitalizeAscii & " " & lastName.capitalizeAscii

# Generar un nombre de archivo aleatorio
proc generateRandomFileName(extension: string): string =
  const chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
  var fileName = ""
  for i in 0..10:  # Longitud del nombre de archivo aleatorio
    fileName.add(chars[rand(chars.high)])
  result = fileName & "." & extension

# Nombre completo para formatear
let firstName = "juan"
let lastName = "perez"
let fullName = formatFullName(firstName, lastName)

# Generar nombre de archivo aleatorio
let randomFileName = generateRandomFileName("txt")

# Guardar el nombre formateado en el archivo
writeFile(randomFileName, fullName)

echo "Nombre formateado: ", fullName
echo "Guardado en archivo: ", randomFileName