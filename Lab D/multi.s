section .bss
    pointer: resd 1
    buffer: resb 601 ;skipping the trash value (first of buffer)

section .data
    state: dw 0xACE1

section .rodata
    mask: dw 0x002D
    first_format: db "%02hhx", 0 ;format for char [2]
    second_format: db "%04hx", 0 ;format for int [4]
    newline: db 10, 0
    x_struct: db 5
    x_num: db 0xaa, 1,2,0x44,0x4f
    y_struct: db 6
    y_num: db 0xaa, 1,2,3,0x44,0x4f

section .text

global main
extern printf, stdin,fgets, malloc, strlen

main:

    mov eax, [esp+4]       
    mov ebx, [esp+8]        
    cmp eax, 1
    jne entered_input

    push x_struct
    push y_struct
    call add_multi
    push eax
    call print_multi
    add esp, 12
    ret

entered_input:
    mov eax, [ebx + 4]          
    cmp word[eax], "-I"
    je I_flag
    cmp word[eax], "-R"
    je R_flag
    ret

I_flag:
    call process_numbers_input
    push eax
    call process_numbers_input
    push eax
    call add_multi
    push eax
    call print_multi
    add esp, 12
    ret

R_flag:
    call PRmulti
    push eax
    call PRmulti
    push eax
    call add_multi
    push eax
    call print_multi
    add esp, 12
    ret

print_multi:
    push ebp
    mov ebp, esp
    pushad

    mov eax, dword[ebp+8]
    movzx ebx, byte[eax]

    number_loop:
        pushad
        movzx ecx, byte[eax + ebx]
        push ecx
        push first_format
        call printf     
        add esp, 8
        popad
        dec ebx
        cmp ebx, 0
        jne number_loop
    
    push newline
    call printf
    add esp, 4
    popad
    pop ebp
    ret

process_numbers_input:
    push ebp
    mov ebp, esp
    pushad

    ;reading max of 600 characters from input (stdin) to buffer+1
    push dword[stdin]
    push 600
    mov eax, buffer
    add eax, 1
    push eax
    call fgets
    add esp, 12

    ;storing the length of buffer (+1)
    mov eax, buffer
    add eax, 1
    push eax
    call strlen
    add esp, 4
    mov esi, eax            

    ;allocating memory of size/2 + 1 for processing pair of input
    shr eax, 1
    add eax, 1
    push eax
    call malloc
    add esp, 4
    mov dword[pointer], eax
    
    ;store the num array length in the struct
    mov ebx, esi
    shr ebx, 1
    mov byte[eax], bl

    sub esi, 3      ;skip 3 last values of esi (\n, indexes, pair)
    mov ebx, 0
    mov ecx, 0

check_input:    ;converting the pair to hexadecimal
    mov bx, word[buffer + 1 + esi]
    sub esi, 2

    cmp bl, '9'
    jg first_letter
    sub bl, '0'
handle_first_digit:
    cmp bh, '9'
    jg second_letter
    sub bh, '0'
handle_second_digit:
    shl bl, 4 ; making space for second num
    or bl, bh ; adding them together
    mov byte[eax + ecx + 1], bl
    inc ecx
    cmp esi, -1
    jge check_input
    popad
    pop ebp
    mov eax, dword[pointer]
    ret

first_letter:
    sub bl, 'a'
    add bl, 10
    jmp handle_first_digit
second_letter:
    sub bh, 'a'
    add bh, 10
    jmp handle_second_digit


add_multi:
    push ebp
    mov ebp, esp
    pushad

    mov eax, [ebp + 8]
    mov ebx, [ebp + 12]
    call MaxMin

    mov esi, eax
    mov edi, ebx

    movzx eax, byte[esi]            ;we save in eax the size of the bigger number
    add eax, 2
    push eax
    call malloc
    pop ebx
    dec ebx
    mov dword[pointer], eax
    mov byte[eax], bl
    inc eax
    mov ecx, 0          ;ecx is used to store the carry (for add_multi)
    mov edx, 0          ;edx is used to store the counter
    
loop_multi:
    movzx ebx, byte[esi + 1 + edx]
    add ebx, ecx
    movzx ecx, byte[edi + 1 + edx]
    add ebx, ecx
    mov cl, bh
    mov byte[eax], bl
    inc eax
    inc edx
    cmp byte[edi], dl
    jne loop_multi
    
    cmp byte[esi], dl
    je handle_carry


handle_longer_number_rest:
    ; add the remaining bytes of the longer number to the result
    movzx ebx, byte[esi + 1 + edx]
    add ebx, ecx
    mov cl, bh
    mov byte[eax], bl
    inc eax
    inc edx
    cmp byte[esi], dl
    jne handle_longer_number_rest

handle_carry:
    ; store the remaining carry
    mov byte[eax], cl
    push esi
    call print_multi
    push edi
    call print_multi
    add esp, 8
    popad
    pop ebp
    mov eax, dword[pointer]
    ret

MaxMin:
    movzx ecx, byte[eax]
    movzx edx, byte[ebx]
    cmp ecx, edx
    ja dont_swap
    mov ecx, eax
    mov eax, ebx
    mov ebx, ecx
    dont_swap:
    ret

rand_num:
    push ebp
    mov ebp, esp
    pushad

    movzx eax, word[state]
    and ax, [mask]
    mov bx, 0

    calculate_parity:
        mov cx, ax
        and cx, 01
        xor bx, cx
        shr ax, 1
        jne calculate_parity

    shr word[state], 1
    shl bx, 15
    or [state], bx

    popad
    pop ebp
    movzx eax, word [state]
    ret

PRmulti:
    push ebp
    mov ebp, esp
    pushad
    
    continue_if_zero:
        call rand_num
        cmp al, 0
        je continue_if_zero

    movzx ecx, al
    add ecx, 1
    push ecx
    call malloc
    pop ecx
    dec ecx
    mov byte[eax], cl
    mov dword[pointer], eax
    mov esi, eax
    mov edi, 0

    loop_rnd:
        call rand_num
        mov byte[esi + edi + 1], al
        inc edi
        dec ecx
        cmp ecx, 0
        jne loop_rnd

    popad
    pop ebp
    mov eax, [pointer]
    ret