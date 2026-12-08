format ELF64 executable
entry start

segment readable writeable
    msg db 'Enter N: '
    msg_len = $ - msg
    input rb 100
    output rb 100

segment readable executable

start:
    mov rax, 1
    mov rdi, 1
    mov rsi, msg
    mov rdx, msg_len
    syscall

    mov rax, 0
    mov rdi, 0
    mov rsi, input
    mov rdx, 100
    syscall

    mov rsi, input
    xor rax, rax

read_number:
    movzx rbx, byte [rsi]
    cmp bl, 10
    je number_ready
    cmp bl, 13
    je number_ready
    cmp bl, '0'
    jb number_ready
    cmp bl, '9'
    ja number_ready

    sub bl, '0'
    imul rax, 10
    movzx rbx, bl
    add rax, rbx

    inc rsi
    jmp read_number

number_ready:
    mov r12, rax

    mov r13, 1
    xor r14, r14

cycle:
    cmp r13, r12
    ja finish

    mov rax, r13
    xor rdx, rdx
    mov rbx, 5
    div rbx

    cmp rdx, 0
    je next_number

    mov rax, r13
    xor rdx, rdx
    mov rbx, 11
    div rbx

    cmp rdx, 0
    je next_number

    inc r14

next_number:
    inc r13
    jmp cycle

finish:
    mov rax, r14
    mov rbx, 10
    lea rsi, [output + 99]
    mov byte [rsi], 10
    dec rsi

convert:
    xor rdx, rdx
    div rbx
    add dl, '0'
    mov [rsi], dl
    dec rsi

    test rax, rax
    jnz convert

    inc rsi

    mov rax, 1
    mov rdi, 1
    lea rdx, [output + 100]
    sub rdx, rsi
    syscall

    mov rax, 60
    xor rdi, rdi
    syscall
