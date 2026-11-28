; Materia: Lenguajes de Interfaz 
; Alumno: Aguirre Grijalva Eduardo Agustin
; Horario: 8-9 AM
; Docente: Dr. José Luis Medina Jimenez 
; Práctica: PRACTICA 01 - CURSOR MOVIMIENTO 
; Descripción: es un programa donde cambiamos el color del texto y el fondo 
; de la consola, y usamos la funcion Gotoxy para mover el cursor a distintas 
; posiciones y sobrescribir parte de una palabra con otro color.

INCLUDE Irvine32.inc

.data
	aviso        BYTE "Presione una tecla para avanzar. ", 0   
	textoInicial BYTE "ABCD", 0                                
	remplazo     BYTE "XY", 0 ; texto que va encima de "CD"

.code
main PROC
	; Manipulacion de color de consola y texto
	mov  eax, yellow + (blue*16); letra amarilla, fondo azul
	call SetTextColor                   
	call Clrscr ; limpia la pantalla con ese color

	mov  edx, OFFSET aviso              
	call WriteString                    
	call ReadChar ; espera una tecla

	mov  dl, 4 ; columna 4
	mov  dh, 2 ; renglon 2
	call Gotoxy ; mueve el cursor ahi

	mov  edx, OFFSET textoInicial       
	call WriteString                    
	call ReadChar                      

	mov  dl, 6 ; columna 6 
	mov  dh, 2 ; mismo renglon
	call Gotoxy ; mueve el cursor encima de "CD"

	mov  eax, black + (white*16) ; letra negra, fondo blanco
	call SetTextColor 

	mov  edx, OFFSET remplazo          
	call WriteString                    
	call ReadChar                       

	mov  eax, lightGray + (black*16) ; regresa al color normal de consola
	call SetTextColor

	exit                               
main ENDP
END main