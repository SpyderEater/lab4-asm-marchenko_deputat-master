.intel_syntax noprefix
.global func

.text
func:
    push rbp
    mov rbp, rsp    # set up stack frame
    mov r10, rcx        # size counter

loop:
    cmp r10, 0
    je end
    
    sub r10, 1
    mov eax, dword ptr [rdi + r10*4]
    mov r11d, dword ptr [rsi + r10*4]
    mov r8b, byte ptr [rdx + r10]

    cmp eax, 0
    je set_zero

    mov eax, r11d       # dividend = b[i]
    push rdx            # save result array pointer
    cdq                 # sign extend eax to edx:eax
    mov r9d, [rdi + r10*4]  # divisor = a[i]
    idiv r9d            # edx = remainder
    mov r8d, edx        # save remainder
    pop rdx             # restore result array pointer

    cmp r8d, 0
    je set_one
    mov byte ptr [rdx + r10], 0

    jmp loop

set_one:
    mov byte ptr [rdx + r10], 1
    jmp loop

set_zero:
    mov byte ptr [rdx + r10], 0
    jmp loop

end:
    pop rbp
    ret

