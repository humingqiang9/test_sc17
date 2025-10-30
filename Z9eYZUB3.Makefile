# Exemplo de Makefile com dependências entre alvos

# Alvo principal
all: programa

# O alvo 'programa' depende dos arquivos objeto
programa: main.o utils.o
	@echo "Linkando o programa..."
	gcc -o programa main.o utils.o

# Regras para compilar os arquivos objeto
main.o: main.c
	@echo "Compilando main.c..."
	gcc -c main.c

utils.o: utils.c
	@echo "Compilando utils.c..."
	gcc -c utils.c

# Alvo para limpar arquivos objeto e o executável
clean:
	@echo "Limpando arquivos..."
	rm -f *.o programa

# Alvo para simular a existência dos arquivos .c
main.c:
	@echo "#include <stdio.h>\nint main() { printf(\"Hello\\n\"); return 0; }" > main.c

utils.c:
	@echo "#include <stdio.h>\nvoid utils_func() { printf(\"Utils\\n\"); }" > utils.c