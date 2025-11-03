# Makefile com dependências entre alvos

# Alvo principal
all: programa

# O alvo 'programa' depende dos arquivos objeto
programa: main.o utils.o
	gcc -o programa main.o utils.o

# Compilação dos arquivos objeto
main.o: main.c
	gcc -c main.c

utils.o: utils.c
	gcc -c utils.c

# Dependência entre arquivos
main.o: utils.h
utils.o: utils.h

# Alvo para limpar arquivos temporários
clean:
	rm -f *.o programa

# Alvo para criar arquivo header necessário
utils.h:
	touch utils.h

# Alvo para criar arquivos fonte necessários
main.c:
	touch main.c

utils.c:
	touch utils.c

.PHONY: all clean