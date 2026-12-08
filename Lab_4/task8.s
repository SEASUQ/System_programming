format ELF64 executable
entry start

segment readable writeable
    prompt db 'Enter n: '
    prompt_len = $ - prompt
    newline db 10
    buffer rb 64

segment readable executable

start:
    mov rax, 1
    mov rdi, 1
    mov rsi, prompt
    mov rdx, prompt_len
    syscall

    mov rax, 0
    mov rdi, 0
    mov rsi, buffer
    mov rdx, 64
    syscall

    mov rsi, buffer
    xor rax, rax
    mov r9, 10

parse:
    movzx r10, byte [rsi]
    cmp r10, 10
    je transform
    cmp r10, 13
    je transform
    sub r10, '0'
    imul rax, 10
    add rax, r10
    inc rsi
    jmp parse

transform:
    mov r12, rax
    xor rbx, rbx
    mov r8, 10

convert:
    mov rax, r12
    xor rdx, rdx
    div r9

    imul rdx, r8
    add rbx, rdx

    imul r8, 100
    mov r12, rax

    test r12, r12
    jnz convert

    mov rax, rbx
    mov rsi, buffer
    add rsi, 64
    xor rcx, rcx

print_loop:
    xor rdx, rdx
    div r9
    add dl, '0'
    dec rsi
    mov [rsi], dl
    inc rcx
    test rax, rax
    jnz print_loop

    mov rax, 1
    mov rdi, 1
    mov rdx, rcx
    syscall

    mov rax, 1
    mov rdi, 1
    mov rsi, newline
    mov rdx, 1
    syscall

    mov rax, 60
    xor rdi, rdi
    syscall
