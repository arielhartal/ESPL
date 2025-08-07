section .bss
    char: resb 1         ;char ch;
section .data
    infile: dd 0         ;int inFile = 0;
    outfile: dd 1        ;int outFile = 1;
section .rodata
    newline: db 10      ;ascii value for newline
section .text
global _start
global system_call
extern strlen
_start:
    pop    dword ecx    ; ecx = argc
    mov    esi,esp      ; esi = argv
    ;; lea eax, [esi+4*ecx+4] ; eax = envp = (4*ecx)+esi+4
    mov     eax,ecx     ; put the number of arguments into eax
    shl     eax,2       ; compute the size of argv in bytes
    add     eax,esi     ; add the size to the address of argv 
    add     eax,4       ; skip NULL at the end of argv
    push    dword eax   ; char *envp[]
    push    dword esi   ; char* argv[]
    push    dword ecx   ; int argc

    call    main        ; int main( int argc, char *argv[], char *envp[] )

    mov     ebx,eax
    mov     eax,1
    int     0x80
    nop
        
system_call:
    push    ebp             ; Save caller state
    mov     ebp, esp
    sub     esp, 4          ; Leave space for local var on stack
    pushad                  ; Save some more caller state

    mov     eax, [ebp+8]    ; Copy function args to registers: leftmost...        
    mov     ebx, [ebp+12]   ; Next argument...
    mov     ecx, [ebp+16]   ; Next argument...
    mov     edx, [ebp+20]   ; Next argument...
    int     0x80            ; Transfer control to operating system
    mov     [ebp-4], eax    ; Save returned value...
    popad                   ; Restore caller state (registers)
    mov     eax, [ebp-4]    ; place returned value where caller can see it
    add     esp, 4          ; Restore caller state
    pop     ebp             ; Restore caller state
    ret                     ; Back to caller

main:
    mov esi, [esp+4]        ;argc
    mov edi, [esp+8]        ;argv
start_loop:
    add edi, 4
    dec esi
    cmp esi, 0
    je encode
    push dword[edi]         ;push argv[i]
    call strlen
    add esp, 4
    
    mov edx, eax            ;count
    mov eax, 4              ;sys_write
    mov ebx, 1              ;stdout
    mov ecx, dword[edi]     ;argv[i] (buffer)
    int 0x80

    mov eax, 4              ;sys_write
    mov ebx, 1              ;stdout
    mov ecx, newline        ;"\n" (buffer)
    mov edx, 1              ;count
    int 0x80

    mov ebx, dword[edi]
    cmp word[ebx], "-i"
    je open_input
    cmp word[ebx], "-o"
    je open_output
    jmp start_loop
encode:
    mov eax, 3              ;sys_read
    mov ebx, dword[infile]  ;infile
    mov ecx, char           
    mov edx, 1              ;count
    int 0x80
    cmp eax, 0
    jle end_program

    cmp byte[char], 'A'
    jl print_char
    cmp byte[char], 'z'
    jg print_char
    inc byte[char]

print_char:
    mov eax, 4              ;sys_write
    mov ebx, dword[outfile] ;oufile
    mov ecx, char           
    mov edx, 1              ;count
    int 0x80
    jmp encode
end_program:
    ret

open_input:
    mov eax, 5              ;sys_open
    add ebx, 2              ; argv[i] + 2
    mov ecx, 0              ;O_RDONLY
    int 0x80
    cmp eax, 0
    jl end_program          ;if sys_open failed
    mov dword[infile], eax
    jmp start_loop
    
open_output:
    mov eax, 5              ;sys_open
    add ebx, 2              ; argv[i] + 2
    mov ecx, 1101o          ;O_WRONLY | O_CREAT | O_TRUNC
    mov edx, 644o           ;RW-R--R--
    int 0x80
    cmp eax, 0
    jl end_program       ;if sys_open failed
    mov dword[outfile], eax
    jmp start_loop