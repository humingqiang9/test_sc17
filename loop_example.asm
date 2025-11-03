section .data
    msg db 'Loop iteration: ', 0
    count db 0

section .text
    global _start

_start:
    mov ecx, 10          ; Número de iteraciones
    
loop_start:
    cmp ecx, 0           ; Comparar contador con 0
    je loop_end          ; Si es 0, salir del bucle
    
    ; Aquí iría el código del cuerpo del bucle
    ; Por ejemplo, imprimir un mensaje o hacer alguna operación
    dec ecx              ; Decrementar el contador
    jmp loop_start       ; Saltar al inicio del bucle
    
loop_end:
    ; Terminar el programa
    mov eax, 1           ; sys_exit
    mov ebx, 0           ; código de salida
    int 0x80             ; llamar al sistema