#File: Twos_Complement.asm
#Author: Kevin Fosgate
#Description: Take a user prompted integer and return the two's complement using XOR and ADD operations

.text
.globl main
main:
	
	#Get input
	addi $v0, $zero, 4
	la $a0, prompt
	syscall
	
	addi $v0, $zero, 5
	syscall
	
	move $s0, $v0
	
	#Twos complement using only XOR and ADD
	addi $t1, $zero, -1	#All 1s - 0xFFFFFFFF
	xor $t0, $s0, $t1	#Flip every bit
	addi $t0, $t0, 1	#Add 1 for two's compliment
	
	#Print output
	addi $v0, $zero, 4
	la $a0, result
	syscall
	addi $v0, $zero, 1
	move $a0, $t0
	syscall
	
.data
prompt: .asciiz "Enter an integer: "
result: .asciiz "The two's complement is: "