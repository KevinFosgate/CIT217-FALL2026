#File: Part_A_Polynomial_Expression.asm
#Author: Kevin Fosgate
#Purpose: To solve a polynomial equation

.text
.globl main
main:
	
	#print the equation
	addi $v0, $zero, 4
	la $a0, header
	syscall
	
	#Get input value X
	addi $v0, $zero, 4
	la $a0, prompt
	syscall
	
	addi $v0, $zero, 5
	syscall
	
	move $s0, $v0
	
	#calculate the result of x*x*x + 2*x*x + 3*x + 4 and store it in $s1
	mul $t0, $s0, $s0
	mul $t0, $t0, $s0
	mul $t1, $s0, $s0
	mul $t1, $t1, 2
	mul $t2, $s0, 3
	add $t0, $t0, $t1
	add $t0, $t0, $t2
	addi $s1, $t0, 4
	
	#print output
	addi $v0, $zero, 4
	la $a0, result
	syscall
	addi $v0, $zero, 1
	move $a0, $s1
	syscall
	
.data
header: .asciiz "x^3 + 2x^2 + 3x + 4\n"
prompt: .asciiz "Enter a value for x: "
result: .asciiz "The result is: "
