format ELF64 executable
entry start

segment readable writeable
    input rb 4096
    yes_msg db 'YES', 10
    yes_len = $ - yes_msg
    no_msg db 'NO', 10
    no_len = $ - no_msg

segment readable executable

start:
    call read_number
    mov r12, rax

    xor r13, r13
    xor r14, r14

cycle:
    cmp r14, r12
    jge check_result

    call read_number

    cmp rax, 1
    jne next_vote

    inc r13

next_vote:
    inc r14
    jmp cycle

check_result:
    mov rax, r12
    xor rdx, rdx
    mov rbx, 2
    div rbx

    cmp r13, rax
    jg majority

    mov rax, 1
    mov rdi, 1
    mov rsi, no_msg
    mov rdx, no_len
    syscall
    jmp exit

majority:
    mov rax, 1
    mov rdi, 1
    mov rsi, yes_msg
    mov rdx, yes_len
    syscall

exit:
    mov rax, 60
    xor rdi, rdi
    syscall

read_number:
    push rbx

    xor rax, rax
    xor rbx, rbx

read_digit:
    mov rax, 0
    mov rdi, 0
    lea rsi, [input]
    mov rdx, 1
    syscall

    cmp rax, 0
    je number_end

    movzx rax, byte [input]

    cmp al, ' '
    je number_end
    cmp al, 10
    je number_end
    cmp al, 13
    je number_end

    sub al, '0'
    cmp al, 9
    ja number_end

    imul rbx, 10
    movzx rax, al
    add rbx, rax

    jmp read_digit

number_end:
    mov rax, rbx
    pop rbx
    ret
