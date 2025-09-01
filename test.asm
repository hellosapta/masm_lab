.model small
.stack 100h
.data

msg1 db 10,13 "Our programme is: $"

string1 db  10 a,w,r,w,o,p,a,g,c,b

.code
main proc

    mov ax,@data
    mov ds,ax
    
    lea dx,msg1
    mov ah,09h
    int 21h
    
    mov cx,10
    mov si,offset string1
    
    mov bh,0
    loop1:
    mov bl,[si]
    cmp bl,97
    je label1
    cmp bl,101
    je label1
    cmp bl,105
    je label1
    cmp bl,111
    je label1
    cmp bl,117
    je label1
    
     label2:
     inc si
    loop loop1
    
    
    label1:
    inc bh
    jmp label2
    

   main endp
  
 
 end main
