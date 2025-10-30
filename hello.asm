

section     .text   ; create text section
global      _start  ; must be declared for linker
_start:             ; start begins
    mov edx, len    ; move len of message to EDX register
    mov ecx, msg    ; move message to ECX 
    mov ebx, 1      ; set file descriptor
    mov eax, 4      ; sys call for printing
    int 0x80        ; interrupt (int)
    mov eax, 1      ; exit
    int 0x80        
    

; db : define byte
; dw : define word 
; dd : define dword

section     .data   ; create data section
    msg     db "Hello, World!", 0xa     ; declare message (0xa is newline)
    len     equ $ -msg                  ; assign len of message to len 

