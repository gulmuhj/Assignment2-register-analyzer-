section .data
v_a dq 100 
v_b dq 250
v_c dq 500
byte_d db 0x3A
word_d dw 0x1234

numbers dq 10,20,30,40,50
r_direct dq 0
r_indirect dq 0 
r_based dq 0 
r_2 dq 0
r_3 dq 0 
r_5 dq 0

 bit_a db 0x3C
 bit_b db 0x0F
 r_and db 0
 r_or db 0 
 r_xor db 0 
 r_not db 0  


section .text
global main
main:
    mov rbp, rsp; for correct debugging
mov rax,[v_a]
mov rbx,[v_b]
mov rcx,[v_c]
mov al,[byte_d]
mov dx,[word_d]

mov rax,0x123456789ABCDEF0
mov al, 0x55
mov ax,0x1122
mov eax,0xAABBCCDD

mov rax,rbx
mov rcx,100
mov rdx,0x1234

mov rax, [numbers]
mov [r_direct],rax 

lea rbx,[numbers]
mov rax,[rbx]
mov [r_indirect],rax 

lea rbx,[numbers]
mov rcx,2
mov rax,[rbx+rcx*8]
mov [r_based],rax

lea rbx, [numbers]
mov rax,[rbx+8]
mov [r_2],rax
mov rax,[rbx+16]
mov [r_3],rax
mov rax,[rbx+32]
mov [r_5],rax

mov rax,25
sub rax,25

mov ax,3
sub ax,5

mov al,127
add al,1



mov al,[bit_a]
and al,[bit_b]
mov [r_and], al

mov al,[bit_a]
or al,[bit_b]
mov [r_or],al

mov al,[bit_a]
xor al,[bit_b]
mov [r_xor],al

mov al,[bit_a]
not al
mov [r_not],al

mov rax,0
xor rax,rax
ret 
