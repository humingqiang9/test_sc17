section .data
    result_msg db "The sum is: ", 0
    newline db 10, 0

section .bss
    result resb 10

section .text
    global _start

_start:
    ; Load values into registers
    mov eax, 15      ; First number in EAX
    mov ebx, 25      ; Second number in EBX
    add eax, ebx     ; Add EBX to EAX, result in EAX
    
    ; Store the result
    mov [result], eax
    
    ; Print result message
    mov eax, 4       ; sys_write system call
    mov ebx, 1       ; stdout
    mov ecx, result_msg
    mov edx, 12      ; length of message
    int 0x80         ; call kernel
    
    ; Convert number to string and print
    mov eax, [result] ; Load the sum
    call print_number
    
    ; Print newline
    mov eax, 4       ; sys_write system call
    mov ebx, 1       ; stdout
    mov ecx, newline
    mov edx, 1       ; length of newline
    int 0x80         ; call kernel
    
    ; Exit program
    mov eax, 1       ; sys_exit system call
    mov ebx, 0       ; exit status
    int 0x80         ; call kernel

; Function to print a number
print_number:
    push eax
    push ebx
    push ecx
    push edx
    
    mov ebx, 10      ; divisor
    mov ecx, 0       ; digit counter
    
convert_loop:
    xor edx, edx     ; clear remainder
    div ebx          ; divide EAX by 10
    add dl, '0'      ; convert remainder to ASCII
    push dx          ; push digit onto stack
    inc ecx          ; increment digit counter
    test eax, eax    ; check if quotient is zero
    jnz convert_loop ; continue if not zero
    
print_digits:
    pop dx           ; get digit from stack
    mov [result], dl ; store in result buffer
    mov eax, 4       ; sys_write system call
    mov ebx, 1       ; stdout
    mov ecx, result  ; address of digit
    mov edx, 1       ; length
    int 0x80         ; call kernel
    loop print_digits ; repeat for all digits
    
    pop edx
    pop ecx
    pop ebx
    pop eax
    ret