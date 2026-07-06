;._________________.____________________.
;draw.asm
;A x86 nasm 16-bit DOS com draw program                 
; ________    _______        __       __   __  ___ 
;|"      "\  /"      \      /""\     |"  |/  \|  "|
;(.  ___  :)|:        |    /    \    |'  /    \:  |
;|: \   ) |||_____/   )   /' /\  \   |: /'        |
;(| (___\ || //      /   //  __'  \   \//  /\'    |
;|:       :)|:  __   \  /   /  \\  \  /   /  \\   |
;(________/ |__|  \___)(___/    \___)|___/    \___|                                                 
;by justz
;._________________.____________________.
; Purpose:
; Allows user to draw ascii art
;._________________.____________________.
; Program size: max size 512 bytes 
; Actual Size :          216 bytes
;._________________.____________________.
; Program Flow:
;Wait for keystroke (int 16h)
;¦
;+-- ESC(27) quit (ret to DOS)
;+-- WASD move cursor + draw pen
;+-- Arrows change pen char/color redraw status
;+-- Space set pen=space(erase) redraw status
;+-- else loop
;._________________.____________________.
; To Assemble:
; ensure the functions folder is present 
; input: nasm -f bin draw.asm -o draw.com
;._________________.____________________.
;How to use:
; WASD moves drawing cursor, 
; arrow keys cycle pen character and color, 
; spacebar erase character.
;._________________.____________________.
;Works On:
;JOS (my os)| works
;DOSBox     | works
;WinXP      | works
;Win7 32-bit| works
;._________________.____________________.

;data segment***************************     

;setup entry point (segment address)
org 100h

;jump over data segment and start executing whats in the code segment           
jmp main				        

;define what character we will draw
pen db 1
colour db 7

;start of move cursor function
;moves cursor to position in dx 
;dl=col dh=row
mcursor: 
 mov bh,0   ;display page
 mov ah,2	;bios set cursor
 int 10h			
 ret	
;end of move cursor function

;output avatar left
open:
 mov ah,9 ;bios text with color
 mov al,[pen]  ;char to print
 mov bh,0      ;page number
 mov bl,[colour] ;colour
 mov cx,1        ;amount of chars to print
 int 10h         ;do it
 ret 
;end of output avatar

;define of move_right function
;this will move the cursor right one place 
;this is a improved right move over my others   
mright:
;check if we dont go of the start of the map
 cmp dl,79
 je main_loop    
;output avatar right
 call open
;set cursor forward one place
 inc dl
;output cursor
 call mcursor	
;jump to main loop
 jmp main_loop
;end of move_right function

;define of move left
;this will move the cursor left one place
mleft:
;check we dont go off the start of the map 
 cmp dl,0
 je main_loop    
;set cursor back one place
 dec dl
;output cursor
 call mcursor	
;output avatar left
 call open
;output cursor
 call mcursor	 
;jump to main loop     
 jmp main_loop
;end of move_left function 

;define of move_down function 
;this will move the cursor down one place   
mdown: 
;check if we bottom of map
 cmp dh,22
 je main_loop    
;set cursor down one place
 inc dh
;output cursor
 call mcursor	
;output avatar
 call open
;output cursor
 call mcursor	
;jump to main loop 
 jmp main_loop            
;end of move_down function

;define of move_up function 
;this will move the cursor up one place    
mup:
;check if we end of map
 cmp dh,0
 je main_loop
;do the move
;set cursor up one place
 dec dh
;output cursor
 call mcursor	
;output avatar up
 call open
;output cursor
 call mcursor	
;jump to main loop  
 jmp main_loop
;end of move_up function

;define pen select up
pen_select_up:
 inc byte [pen]
 jmp pen_select
;end of 
 
;define pen select up
pen_select_down:
 dec byte [pen]
 jmp pen_select
;end of 

;color left
colour_select_left:
 inc byte [colour]
 jmp pen_select
;end of 

;define pen select up
colour_select_right:
 dec byte [colour]
 jmp pen_select
;end of 

;define space
;used to del chars
space:
 mov byte [pen],20h    ;move space char into pen
 jmp pen_select
;end of
 
;define pen_select function
pen_select:
 call mcursor
 call open
 jmp main_loop
;end of 

;code segment***************************

;define main                                                                       
main: 
;output selected pen (top left)
 mov dh,0 ;col
 mov dl,0 ;row
 call mcursor
 call open
 call mcursor
 
;game loop 
main_loop:
;user input
 mov ah,0     
 int 16h
 
;input loop 
;allow user to change the pens direction
 cmp al,27    
 je quit   ; ESC to quit
 cmp al,'w'   
 je mup
 cmp al,'s'
 je mdown
 cmp al,'a'
 je mleft
 cmp al,'d'
 je mright
 
;arrow keys pen select  
 cmp ah,4dh
 je colour_select_right  
 cmp ah,4bh
 je colour_select_left  
 cmp ah,48h
 je pen_select_up       
 cmp ah,50h
 je pen_select_down
 
;space bar select space char
 cmp al,20h
 je space
 
 jmp main_loop
;end of input loop


;define quit
quit:  
;return to kernel (dos)
 ret
 
;._________________._________________eof.