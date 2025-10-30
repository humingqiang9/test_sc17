# Función para calcular la desviación estándar
calcular_desviacion_estandar <- function(datos) {
  # Calcular la media
  media <- mean(datos)
  
  # Calcular las diferencias al cuadrado
  diferencias_cuadrado <- (datos - media)^2
  
  # Calcular la varianza (promedio de diferencias al cuadrado)
  varianza <- sum(diferencias_cuadrado) / (length(datos) - 1)
  
  # Calcular la desviación estándar (raíz cuadrada de la varianza)
  desviacion_estandar <- sqrt(varianza)
  
  return(desviacion_estandar)
}

# Alternativamente, una versión más concisa:
std_dev <- function(datos) {
  sqrt(sum((datos - mean(datos))^2) / (length(datos) - 1))
}

# Ejemplo de uso:
# datos_ejemplo <- c(1, 2, 3, 4, 5)
# resultado <- calcular_desviacion_estandar(datos_ejemplo)
# print(resultado)