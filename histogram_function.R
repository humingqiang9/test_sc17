# Função para gerar um histograma e salvar em um arquivo com nome aleatório
gerar_histograma_aleatorio <- function(dados = NULL, tipo_saida = "png", dir_saida = ".") {
  # Se não for fornecido um conjunto de dados, gerar dados aleatórios
  if (is.null(dados)) {
    dados <- rnorm(1000, mean = 50, sd = 15)  # Gerando 1000 valores normais
  }
  
  # Gerar um nome de arquivo aleatório
  nome_arquivo <- paste0(sample(c(letters, 0:9), 10, replace = TRUE), collapse = "")
  caminho_arquivo <- file.path(dir_saida, paste0(nome_arquivo, ".", tipo_saida))
  
  # Salvar o histograma no formato especificado
  if (tipo_saida == "png") {
    png(caminho_arquivo, width = 800, height = 600)
  } else if (tipo_saida == "jpeg" || tipo_saida == "jpg") {
    jpeg(caminho_arquivo, width = 800, height = 600)
  } else if (tipo_saida == "pdf") {
    pdf(caminho_arquivo, width = 8, height = 6)
  } else {
    stop("Tipo de saída não suportado. Use 'png', 'jpeg', 'jpg' ou 'pdf'.")
  }
  
  # Criar o histograma
  hist(dados, 
       main = "Histograma Gerado Aleatoriamente", 
       xlab = "Valores", 
       ylab = "Frequência", 
       col = "lightblue", 
       border = "black")
  
  # Fechar o dispositivo gráfico
  dev.off()
  
  cat("Histograma salvo em:", caminho_arquivo, "\n")
  return(caminho_arquivo)
}

# Exemplo de uso:
# gerar_histograma_aleatorio()
# gerar_histograma_aleatorio(rnorm(500), tipo_saida = "pdf")