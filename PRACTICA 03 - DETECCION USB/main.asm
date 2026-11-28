; Materia: Lenguajes de Interfaz 
; Alumno: Aguirre Grijalva Eduardo Agustin
; Horario: 8-9 AM
; Docente: Dr. José Luis Medina Jiménez 
; Práctica: PRACTICA 03 - DETECCION USB
; Descripción: es un programa que consulta las unidades de almacenamiento 
; conectadas en la computadora usando una función de Windows, las muestra en 
; pantalla y permite actualizar la lista al conectar o retirar una USB hasta 
; presionar la tecla ESC

INCLUDE Irvine32.inc
GetLogicalDrives PROTO STDCALL

.data
titulo byte "UNIDADES DISPONIBLES", 0
aviso byte "CONECTE O RETIRE LA USB Y PRESIONE UNA TECLA PARA ACTUALIZAR", 0
salida byte "PRESIONAR 'ESC' PARA TERMINAR", 0
unidad byte "A:\", 0
mascara dword ?

.code
main PROC
Actualizar:
	call clrscr
	mov edx, offset titulo
	call writestring
	call crlf

	invoke GetLogicalDrives
	cmp eax, 0
	je ErrorLectura

	mov mascara, eax
	mov unidad, 'A'

Revisar: 
	test mascara, 1 ; revisa bit por bit
	jz Siguiente
	
	mov edx, offset unidad
	call writestring
	call crlf

Siguiente:  
	shr mascara, 1
	inc unidad

	cmp unidad, 'Z' ; verifica si es menor
	jbe Revisar ; si es menor a las letras disponibles, va a revisar en la mascara

Esperar:
	; esperar que se asigne esc para salir del programa
	; si es diferente a 'esc', se regresa a actualizar la lectura de la usb
	call crlf                                                           
	mov edx, offset aviso                                              
	call writestring                                                    
	call crlf                                                          

	mov edx, offset salida                                               
	call writestring                                                   
	call crlf                                                            

	call ReadChar ; espera a que presiones cualquier tecla y la guarda en al
	cmp al, 27 ; compara la tecla presionada con 27 
	je Salir  ; si presionas ESC, salta hacia el final del programa
	jmp Actualizar

ErrorLectura:                                                           
	nop
Salir:                                                                   
	exit
		
main ENDP

END main