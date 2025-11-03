# Exemplo de uso da função gerar_histograma_aleatorio

# Carregar a função
source("histogram_function.R")

# Exemplo 1: Usar dados padrão
cat("Exemplo 1: Dados padrão\n")
arquivo1 <- gerar_histograma_aleatorio()

# Exemplo 2: Usar dados personalizados
cat("\nExemplo 2: Dados personalizados\n")
dados_personalizados <- rnorm(500, mean = 100, sd = 20)
arquivo2 <- gerar_histograma_aleatorio(dados_personalizados)

# Exemplo 3: Diferente formato de saída
cat("\nExemplo 3: Formato PDF\n")
arquivo3 <- gerar_histograma_aleatorio(tipo_saida = "pdf")

# Exemplo 4: Diferente formato JPEG
cat("\nExemplo 4: Formato JPEG\n")
arquivo4 <- gerar_histograma_aleatorio(tipo_saida = "jpeg")

cat("\nTodos os histogramas foram gerados com sucesso!\n")
cat("Arquivos criados:\n")
cat("-", arquivo1, "\n")
cat("-", arquivo2, "\n")
cat("-", arquivo3, "\n")
cat("-", arquivo4, "\n")