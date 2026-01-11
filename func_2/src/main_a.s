.intel_syntax noprefix
.global main
.extern printf
.extern func

.data
fmt_case:   .string "\nCase %d: %s\n"
fmt_res:    .string "min: %d\nmax: %d\nmean: %f\nvar: %f\n"

case1str:   .string "normal"
case2str:   .string "empty"
case3str:   .string "same elements"

arr1:   .long 1, 2, 3
arr2:   # empty array 
arr3:   .long 1, 1, 1, 1

minv:   .long 0
maxv:   .long 0
mean:   .double 0.0
var:    .double 0.0

.text
main:
    push rbp

# Case 1: normal

    mov edi, 1
    lea rsi, [rip + case1str]
    lea rdx, [rip + fmt_case]
    lea rdi, [rip + fmt_case]
    mov esi, 1
    lea rdx, [rip + case1str]
    mov eax, 0
    call printf

    lea rdi, [rip + arr1]
    mov rsi, 3
    lea rdx, [rip + minv]
    lea rcx, [rip + maxv]
    lea r8,  [rip + mean]
    lea r9,  [rip + var]
    call func

    lea rdi, [rip + fmt_res]
    mov esi, [rip + minv]
    mov edx, [rip + maxv]
    movsd xmm0, [rip + mean]
    movsd xmm1, [rip + var]
    mov eax, 2
    call printf

# Case 2: empty

    lea rdi, [rip + fmt_case]
    mov esi, 2
    lea rdx, [rip + case2str]
    mov eax, 0
    call printf

    lea rdi, [rip + arr2]
    mov rsi, 0
    lea rdx, [rip + minv]
    lea rcx, [rip + maxv]
    lea r8,  [rip + mean]
    lea r9,  [rip + var]
    call func

    lea rdi, [rip + fmt_res]
    mov esi, [rip + minv]
    mov edx, [rip + maxv]
    movsd xmm0, [rip + mean]
    movsd xmm1, [rip + var]
    mov eax, 2
    call printf

# Case 3: same elements

    lea rdi, [rip + fmt_case]
    mov esi, 3
    lea rdx, [rip + case3str]
    mov eax, 0
    call printf

    lea rdi, [rip + arr3]
    mov rsi, 4
    lea rdx, [rip + minv]
    lea rcx, [rip + maxv]
    lea r8,  [rip + mean]
    lea r9,  [rip + var]
    call func

    lea rdi, [rip + fmt_res]
    mov esi, [rip + minv]
    mov edx, [rip + maxv]
    movsd xmm0, [rip + mean]
    movsd xmm1, [rip + var]
    mov eax, 2
    call printf

    pop rbp
    mov eax, 0
    ret