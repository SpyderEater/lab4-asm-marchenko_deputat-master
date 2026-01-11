.intel_syntax noprefix
.global main
.extern func
.extern printf

.data
arr1:       .long 5, 2, 7, 3          # first array
arr2:       .long 1, 5, 7, 6          # second array  
result:     .byte 0, 0, 0, 0          # result array
size:       .quad 4                      # array size
fmt_d:      .string "%d "               # int/byte print format
nl:         .string "\n"

.text
main:
    push rbp
    mov rbp, rsp
    sub rsp, 32                 # local storage (keeps 16B alignment)
    
    # Set up arguments for func(arr1, arr2, result, size)
    lea rdi, [rip + arr1]     # first argument: arr1
    lea rsi, [rip + arr2]     # second argument: arr2  
    lea rdx, [rip + result]   # third argument: result
    mov rcx, [rip + size]     # fourth argument: size
    
    # Call the function
    call func

    # Print line: result (bytes)
    lea rdx, [rip + result]
    mov rcx, [rip + size]
.Lprint_res:
    cmp rcx, 0
    je .Lafter_res
    movzx esi, byte ptr [rdx]
    lea rdi, [rip + fmt_d]
    xor eax, eax
    mov [rbp-8], rcx
    mov [rbp-16], rdx
    call printf
    mov rcx, [rbp-8]
    mov rdx, [rbp-16]
    add rdx, 1
    dec rcx
    jmp .Lprint_res
.Lafter_res:
    lea rdi, [rip + nl]
    xor eax, eax
    call printf
    mov eax, 0
    leave
    ret
