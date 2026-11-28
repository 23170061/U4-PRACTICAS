; Materia: Lenguajes de Interfaz 
; Alumno: Aguirre Grijalva Eduardo Agustin
; Horario: 8-9 AM
; Docente: Dr. José Luis Medina Jiménez 
; Práctica: PRACTICA 02 - PROGRAMACION HIBRIDA
; Descripción: es un programa donde creamos la función Sumar en ensamblador 
; y la dejamos pública para que pueda ser llamada desde un archivo en lenguaje C, 
; recibiendo dos números, sumándolos y regresando el resultado.

INCLUDE Irvine32.inc

option casemap:none

.data

.code
Sumar PROC PUBLIC primero:SDWORD, segundo:SDWORD ; funcion que recibe 2 numeros con signo
    mov eax, primero                    
    add eax, segundo                    

    ret ; regresa, el resultado queda en EAX

Sumar ENDP
END ; sin main, este archivo solo tiene la funcion