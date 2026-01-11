.intel_syntax noprefix
.global func

.data
zero: .double 0.0

.text
func:
    push rbp

    
    mov r10, rsi         # r10 = index
    
    cmp r10, 0  
    je empty

    mov eax, [rdi]         # first element
    mov [rdx], eax         # *min = arr[0]
    mov [rcx], eax         # *max = arr[0]

    movsd xmm2, [rip + zero]        # sum = 0.0
    movsd xmm3, [rip+zero] # variance = 0 for now

    
array_1:
    sub r10, 1

    mov eax, [rdi + r10*4]  # arr[r10]
    cvtsi2sd xmm0, eax      # making arr[r10] into double
    addsd xmm2, xmm0       # sum += arr[r10]

    cmp eax, [rdx]  # min check
    jl min

    cmp eax, [rcx]  # max check
    jg max

    cmp r10, 0  # check for the end of the cycle
    jg array_1
    jmp inter
min:
    mov [rdx], eax # swap of the elements
 
    cmp r10, 0
    jg array_1
    jmp inter
max:
    mov [rcx], eax  # swap of the elements

    cmp r10, 0
    jg array_1

inter:
    cvtsi2sd xmm1, rsi  
    divsd xmm2, xmm1    # mean calc
    movsd [r8], xmm2    # store mean

    mov r10, rsi 

array_2:
    sub r10, 1

    mov eax, [rdi + r10*4]
    cvtsi2sd xmm0, eax  

    subsd xmm0, xmm2    # var calc
    mulsd xmm0, xmm0
    addsd xmm3, xmm0
    
    cmp r10, 0
    jg array_2

end:
    divsd xmm3, xmm1 
    movsd [r9], xmm3    # store var

done:
    pop rbp
    ret

empty:
    mov eax, 0  # zero setter
    mov [rdx], eax
    mov [rcx], eax
    movsd xmm0, [rip + zero]
    movsd [r8], xmm0
    movsd [r9], xmm0

    jmp done