section .data
    ; Dados a serem armazenados na memória
    msg db 'Dados armazenados na memoria!', 10
    msg_len equ $ - msg
    
    ; Buffer para armazenamento temporário
    buffer: times 256 db 0
    
    ; Prefixo para o nome do arquivo
    filename_prefix db 'random_', 0
    filename_suffix db '.txt', 0
    dev_urandom_path db '/dev/urandom', 0

section .bss
    ; Área de dados não inicializados
    file_descriptor resd 1
    random_name resb 32    ; Buffer para nome aleatório do arquivo
    random_bytes resb 8    ; Bytes aleatórios para o nome

section .text
    global _start

_start:
    ; Copiar mensagem para o buffer na memória
    mov ecx, msg          ; Fonte: mensagem
    mov edi, buffer       ; Destino: buffer na memória
    mov esi, 0            ; Índice
copy_loop:
    cmp esi, msg_len      ; Comparar índice com tamanho da mensagem
    jge copy_done         ; Se índice >= tamanho, terminar cópia
    mov al, [ecx + esi]   ; Carregar byte da mensagem
    mov [edi + esi], al   ; Armazenar no buffer
    inc esi               ; Incrementar índice
    jmp copy_loop
copy_done:

    ; Ler bytes aleatórios de /dev/urandom para gerar parte do nome
    mov eax, 5            ; sys_open
    push random_name      ; salvar random_name no stack temporariamente
    mov ebx, dev_urandom_path
    mov ecx, 0            ; O_RDONLY
    mov edx, 0            ; mode (não é usado com O_RDONLY)
    int 0x80
    mov ebx, eax          ; fd para /dev/urandom
    pop edi               ; restaurar random_name para edi
    
    mov eax, 3            ; sys_read
    mov ecx, random_bytes ; buffer para bytes aleatórios
    mov edx, 8            ; ler 8 bytes
    int 0x80
    
    mov eax, 6            ; sys_close
    int 0x80

    ; Construir nome aleatório do arquivo
    mov edi, random_name
    mov esi, 0
    
    ; Copiar prefixo
    mov ecx, filename_prefix
    mov ebx, 0
prefix_copy_loop:
    mov al, [ecx + ebx]
    cmp al, 0
    je prefix_copy_done
    mov [edi + esi], al
    inc ebx
    inc esi
    jmp prefix_copy_loop
prefix_copy_done:

    ; Converter bytes aleatórios em caracteres hexadecimais
    mov ecx, 0
hex_conversion_loop:
    cmp ecx, 8
    jge hex_conversion_done
    
    ; Pegar byte aleatório
    mov al, [random_bytes + ecx]
    
    ; Converter byte para dois dígitos hexadecimais
    ; Primeiro nibble (4 bits superiores)
    mov bl, al
    shr bl, 4
    cmp bl, 9
    jle hex_digit_1_numeric
    add bl, 'A' - 10
    jmp hex_digit_1_done
hex_digit_1_numeric:
    add bl, '0'
hex_digit_1_done:
    mov [edi + esi], bl
    inc esi
    
    ; Segundo nibble (4 bits inferiores)
    mov bl, al
    and bl, 0x0F
    cmp bl, 9
    jle hex_digit_2_numeric
    add bl, 'A' - 10
    jmp hex_digit_2_done
hex_digit_2_numeric:
    add bl, '0'
hex_digit_2_done:
    mov [edi + esi], bl
    inc esi
    
    inc ecx
    jmp hex_conversion_loop
hex_conversion_done:

    ; Adicionar sufixo .txt
    mov ecx, filename_suffix
    mov ebx, 0
suffix_copy_loop:
    mov al, [ecx + ebx]
    cmp al, 0
    je suffix_copy_done
    mov [edi + esi], al
    inc ebx
    inc esi
    jmp suffix_copy_loop
suffix_copy_done:

    ; Terminador nulo
    mov byte [edi + esi], 0

    ; Abrir ou criar arquivo para escrita
    mov eax, 5            ; sys_open
    mov ebx, random_name  ; nome do arquivo
    mov ecx, 577          ; O_CREAT | O_WRONLY | O_TRUNC
    mov edx, 0644o        ; permissões do arquivo
    int 0x80              ; chamar kernel
    mov [file_descriptor], eax

    ; Escrever dados do buffer no arquivo
    mov eax, 4            ; sys_write
    mov ebx, [file_descriptor]  ; descritor do arquivo
    mov ecx, buffer       ; dados a serem escritos
    mov edx, msg_len      ; tamanho dos dados
    int 0x80              ; chamar kernel

    ; Fechar arquivo
    mov eax, 6            ; sys_close
    mov ebx, [file_descriptor]
    int 0x80

    ; Finalizar programa
    mov eax, 1            ; sys_exit
    mov ebx, 0            ; código de saída
    int 0x80