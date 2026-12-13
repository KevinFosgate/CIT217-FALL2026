#file: Part_B_Expression_With_Integer_Division.asm
#Author: Kevin Fosgate
#Description: Accept two inputs x and y and perfom a division equation with them

.text
.globl main
main:
	
	#print the equation
	addi $v0, $zero, 4
	la $a0, header
	syscall
	
	#Get input value x
	addi $v0, $zero, 4
	la $a0, promptX
	syscall
	
	addi $v0, $zero, 5
	syscall
	
	move $s0, $v0
	
	#Get input value y
	addi $v0, $zero, 4
	la $a0, promptY
	syscall
	
	addi $v0, $zero, 5
	syscall
	
	move $s1, $v0
	
	#Calculate (4x/3) * y and store in $s2
	mul $s2, $s0, 4		#Get 4x
	mul $s2, $s2, $s1	#4xy (multiply all before dividing so integer division truncates only once)
	div $s2, $s2, 3		#4xy / 3
	
	#Print output
	addi $v0, $zero, 4
	la $a0, result
	syscall
	addi $v0, $zero, 1
	move $a0, $s2
	syscall
	
	
.data

header: .asciiz "(4x/3) * y \n"
promptX: .asciiz "Enter a value for x: "
promptY: .asciiz "Enter a value for y: "
result: .asciiz "The result is: "
