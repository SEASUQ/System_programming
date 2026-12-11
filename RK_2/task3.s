format ELF64
public _start
include 'func.asm'

THREAD_FLAGS=2147585792

section '.data' writable

f db "/dev/urandom",0

section '.bss' writable

array rb 1000
stack_1 rb 4096
stack_2 rb 4096
buffer rb 100
random_byte rb 1

n rq 1
fd rq 1
even_count rq 1
odd_count rq 1

done_even rb 1
done_odd rb 1

section '.text' executable

_start:

    mov rsi, [rsp+16]
    call str_number
    mov [n], rax

    mov rdi, f
    mov rax, 2
    xor rsi, rsi
    syscall
    mov [fd], rax

    xor r12, r12

fill:

    cmp r12, [n]
    jge filled

    xor rax, rax
    mov rdi, [fd]
    mov rsi, random_byte
    mov rdx, 1
    syscall

    movzx rax, byte [random_byte]
    xor rdx, rdx
    mov rcx, 100
    div rcx

    mov [array+r12], dl

    inc r12
    jmp fill

filled:

    mov rax, 3
    mov rdi, [fd]
    syscall

    mov rax, [n]
    xor rdx, rdx
    mov rcx, 2
    div rcx
    mov [even_count], rax

    mov rax, [n]
    inc rax
    xor rdx, rdx
    mov rcx, 2
    div rcx
    mov [odd_count], rax

    mov rdi, THREAD_FLAGS
    mov rsi, 4096
    add rsi, stack_1
    mov rax, 56
    syscall

    cmp rax, 0
    je thread_even

    mov rdi, THREAD_FLAGS
    mov rsi, 4096
    add rsi, stack_2
    mov rax, 56
    syscall

    cmp rax, 0
    je thread_odd

wait_loop:

    cmp byte [done_even], 1
    jne wait_loop

    cmp byte [done_odd], 1
    jne wait_loop

    xor r12, r12

output:

    cmp r12, [n]
    jge finish

    movzx rax, byte [array+r12]
    mov rsi, buffer
    call number_str
    call print_str
    call new_line

    inc r12
    jmp output

finish:

    call exit

thread_even:

    mov r8, 1
    mov r9, [even_count]
    call sort

    mov byte [done_even], 1
    call exit

thread_odd:

    xor r8, r8
    mov r9, [odd_count]
    call sort

    mov byte [done_odd], 1
    call exit

sort:

    cmp r9, 1
    jle sort_end

    xor r10, r10

sort_outer:

    xor r11, r11

    mov r14, r9
    dec r14
    sub r14, r10

sort_inner:

    cmp r11, r14
    jge sort_next

    lea r12, [r8+r11*2]
    lea r13, [r12+2]

    movzx rax, byte [array+r12]
    movzx rbx, byte [array+r13]

    cmp rax, rbx
    jle sort_no_swap

    mov [array+r12], bl
    mov [array+r13], al

sort_no_swap:

    inc r11
    jmp sort_inner

sort_next:

    inc r10

    mov rax, r9
    dec rax
    cmp r10, rax
    jl sort_outer

sort_end:

    ret
