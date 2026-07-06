![Screenshot](draw.jpg)

```assembly
;._________________.____________________.
;draw.txt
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
```
