; directive to create BOOT file:
#make_boot#

org 7c00h             ; Origin: The bootloader will be loaded at memory address 0x7C00

push cs                ; Save the Code Segment (CS) value onto the stack
pop ds                 ; Pop the CS value into the Data Segment (DS) register

lea si, msg            ; Load the address of the message into the SI register

mov ah, 0eh            ; Set the AH register to 0Eh for the BIOS teletype output function

print:                
    mov al, [si]      ; Load the next character from the message into AL
    cmp al, 0         ; Compare AL with 0 (null terminator)
    jz done           ; If character is null, jump to the 'done' label 
    int 10h           ; Call BIOS interrupt to print the character in AL
    inc si            ; Move to the next character in the message
    jmp print         ; Repeat the process for the next character

done:
    mov ah, 0         ; Prepare for a BIOS call to wait for a key press
    int 16h           ; Call BIOS interrupt to wait for a key press

mov ax, 0040h         ; Prepare to manipulate system memory
mov ds, ax            ; Load data segment register with the system memory address

mov w.[0072h], 0000h  ; Write the value 0000h to the memory address 0x0072
jmp 0ffffh:0000h      ; Jump to address 0xFFFF:0x0000, which typically resets the CPU

; Constants
new_line equ 13, 10   ; Define a constant for a new line (Carriage Return + Line Feed)

; Message to be printed to the screen
msg db 'hello this is my first boot program!', db new_line, 'press any key to reboot', 0 ; Message with null terminator