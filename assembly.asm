; x86_64 NASM - Linux
; buffer9: input in rdi, output in rax

section .text
global buffer9

digit_sum:
    ; input: rdi = number
    ; output: rax = digit sum
    xor rax, rax            ; sum = 0
    mov rcx, rdi
    ; abs(rcx)
    test rcx, rcx
    jns .ds_loop
    neg rcx
.ds_loop:
    test rcx, rcx
    jz .ds_done
    xor rdx, rdx
    mov rbx, 10
    mov rax, rcx
    xor rdx, rdx
    div rbx                 ; rax = quotient, rdx = remainder
    mov rcx, rax
    pop rax                 ; restore previous sum...
    ; Simplified approach:
    xor rax, rax
    mov rcx, rdi
    test rcx, rcx
    jns .abs_done
    neg rcx
.abs_done:
    mov rbx, 10
.sum_loop:
    test rcx, rcx
    jz .sum_done
    xor rdx, rdx
    mov rax, rcx
    div rbx
    mov rcx, rax
    add rax, rdx            ; This is wrong, let me redo
    jmp .sum_loop
.sum_done:
    ret

; Cleaner implementation using stack
buffer9:
    push rbx
    push r12
    mov r12, rdi            ; r12 = current n
.b9_loop:
    ; calculate digit_sum of r12
    xor rax, rax            ; sum = 0
    mov rcx, r12
    test rcx, rcx
    jns .b9_abs
    neg rcx
.b9_abs:
    mov rbx, 10
.b9_ds:
    test rcx, rcx
    jz .b9_check
    xor rdx, rdx
    push rax
    mov rax, rcx
    div rbx
    mov rcx, rax
    pop rax
    add rax, rdx
    jmp .b9_ds
.b9_check:
    cmp rax, 9
    je .b9_done
    inc r12
    jmp .b9_loop
.b9_done:
    mov rax, r12
    pop r12
    pop rbx
    ret
