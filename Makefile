# Exemplo de Makefile com dependências entre alvos

# Variáveis
CC = gcc
CFLAGS = -Wall -g
TARGET = programa
SOURCES = main.c utils.c
OBJECTS = $(SOURCES:.c=.o)

# Alvo principal depende dos objetos
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

# Regra para compilar os arquivos objeto
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Alvo para limpar arquivos compilados
clean:
	rm -f $(OBJECTS) $(TARGET)

# Alvo para executar o programa (depende do alvo principal)
run: $(TARGET)
	./$(TARGET)

# Alvo para instalar (depende do alvo principal)
install: $(TARGET)
	cp $(TARGET) /usr/local/bin/

# Alvo para testar (depende do alvo principal)
test: $(TARGET)
	./$(TARGET) --test

# Alvo falso para não ser confundido com arquivos
.PHONY: clean run install test