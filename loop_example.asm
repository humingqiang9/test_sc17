section .text
    global _start

_start:
    mov ecx, 10          ; contador del bucle

loop_start:
    ; Aquí va el cuerpo del bucle
    ; Por ejemplo, simplemente decrementamos el contador
    dec ecx

    ; Comparamos el contador con 0
    cmp ecx, 0

    ; Si no es cero, volvemos al inicio del bucle
    jnz loop_start

    ; Salimos del programa
    mov eax, 1          ; sys_exit
    int 0x80