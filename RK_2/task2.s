
format ELF64
public _start

extrn initscr
extrn endwin
extrn stdscr
extrn getmaxx
extrn getmaxy
extrn move
extrn addch
extrn refresh
extrn getch
extrn noecho
extrn cbreak
extrn clear
extrn exit
extrn sin
extrn cos

section '.data' writable

A dq 14.0
omega dq 0.25
step dq 0.15

section '.bss' writable

xmax dq 1
ymax dq 1
centerX dq 1
centerY dq 1
angle dq 1
sinval dq 1

section '.text' executable

_start:

    call initscr
    call noecho
    call cbreak
    call clear

    mov rdi, [stdscr]
    call getmaxx
    mov [xmax], rax

    mov rdi, [stdscr]
    call getmaxy
    mov [ymax], rax

    xor rdx, rdx
    mov rax, [xmax]
    mov rcx, 2
    div rcx
    mov [centerX], rax

    xor rdx, rdx
    mov rax, [ymax]
    mov rcx, 2
    div rcx
    mov [centerY], rax

    xor r12, r12

loop_start:

    cmp r12, [xmax]
    jge finish

    mov rax, r12
    sub rax, [centerX]

    cvtsi2sd xmm0, rax
    mulsd xmm0, [step]
    mulsd xmm0, [omega]

    movsd [angle], xmm0

    movsd xmm0, [angle]
    call sin
    movsd [sinval], xmm0

    movsd xmm0, [angle]
    call cos

    mulsd xmm0, [sinval]
    mulsd xmm0, [A]

    cvtsd2si rax, xmm0

    mov rdx, [centerY]
    sub rdx, rax

    cmp rdx, 0
    jl next

    cmp rdx, [ymax]
    jge next

    mov rdi, rdx
    mov rsi, r12
    call move

    mov rdi, '*'
    call addch

    call refresh

next:

    inc r12
    jmp loop_start

finish:

    call refresh
    call getch
    call endwin
    call exit
