# Definir la variable para el nombre del ejecutable
EXECUTABLE_NAME := myprogram

# Generar un nombre aleatorio para el archivo
RANDOM_FILE := $(shell echo $$$$RANDOM)

# Regla para crear un archivo con el nombre aleatorio que contiene el nombre del ejecutable
random_file:
	@echo "$(EXECUTABLE_NAME)" > $(RANDOM_FILE)
	@echo "Nombre del ejecutable guardado en archivo: $(RANDOM_FILE)"
	@echo "Contenido del archivo: $$(cat $(RANDOM_FILE))"

# Regla por defecto
.PHONY: random_file