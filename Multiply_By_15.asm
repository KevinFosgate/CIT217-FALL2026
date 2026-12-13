#File: Multiply_By_15.asm
#Author: Kevin Fosgate
#Description: Take user inputted integer and multiply it by 15 using only shifts and addition

.text
.globl main
main:

	#Get user input
	addi $v0, $zero, 4
	la $a0, prompt
	syscall
	
	addi $v0, $zero, 5
	syscall
	
	move $s0, $v0
	
	#Shifts and addition only
	sll $t0, $s0, 3
	sll $t1, $s0, 2
	sll $t2, $s0, 1
	add $t3, $t0,  $t1
	add $t3, $t3, $t2
	add $s1, $t3, $s0
	
	#Verify using mult and mflo
	addi $t4, $zero, 15
        mult $s0, $t4
        mflo $s2
        
        #print shift/add result
        addi $v0, $zero, 4
        la   $a0, shiftResult
        syscall
        addi $v0, $zero, 1
        move $a0, $s1
        syscall

        # Print mult/mflo result
        addi $v0, $zero, 4
        la   $a0, multResult
        syscall
        addi $v0, $zero, 1
        move $a0, $s2
        syscall
        
        # Print whether they match
        bne  $s1, $s2, noMatch
        addi $v0, $zero, 4
        la   $a0, match
        syscall
        j done
nomatch:
        addi $v0, $zero, 4
        la   $a0, noMatch
        syscall
        
done:
        addi $v0, $zero, 10
        syscall
        
.data
prompt: .asciiz "Enter an integer: "
shiftResult: .asciiz "shift/add result (x*15): "
multResult: .asciiz "\nmult/mflo result (x*15): "    
match: .asciiz "\nVerification: Results match"
noMatch: .asciiz "\nVerification: Results don't match" 