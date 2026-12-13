# ================================================================
# File: NumberAnalyzer.asm
# Author: Kevin Fosgate
# Purpose: Ask user for an integer, report whether integer is 
# positive, negative or zero and whether number is even or odd.
# sequence ends when user inputs 9999
# ================================================================

.data
welcomeMsg: .asciiz "CIT-217 Homework 5 - Numnber Analyzer\n"
Prompt: .asciiz "Enter an integer (9999 to exit): "
signLbl: .asciiz "sign: "
parityLbl: .asciiz "Parity: "
posMsg: .asciiz "positive\n"
negMsg: .asciiz "negative\n"
zeroMsg: .asciiz "zero\n"
evenMsg: .asciiz "even\n"
oddMsg: .asciiz "odd\n"
newline: .asciiz "\n"
byeMsg: .asciiz "Goodbye!\n"

.text
.globl main
main:
    # display welcome message (syscall 4 = print string).
    li   $v0, 4
    la   $a0, welcomeMsg
    syscall
    
    li $s0, 9999	# setting sentinal value

loop:			# main repeated input loop
    li   $v0, 4
    la   $a0, Prompt
    syscall

    li   $v0, 5          # read integer
    syscall
    move $t0, $v0        # $t0 = users number

    beq $t0, $s0, goodbye #sentinal: exit without classifying
    
    # --- three way sign decision ---
    li $v0, 4
    la $a0, signLbl
    syscall
    
    bgtz $t0, is_pos	# > 0 -> positive
    bltz $t0, is_neg	# < 0 -> negative
    la $a0, zeroMsg	# otherwise 0
    j print_sign
is_pos:
    la $a0, posMsg
    j print_sign
is_neg:
    la $a0, negMsg
print_sign:
    li $v0, 4
    syscall
    
    # --- even/odd decision ---
    li $v0, 4
    la $a0, parityLbl
    syscall
    
    andi $t1, $t0, 1	# $t1 = lowest bit (0 = even, 1 = odd)
    beqz $t1, is_even
    la $a0, oddMsg
    j print_parity
is_even:
    la $a0, evenMsg	# zero lands here, so zero is even 
print_parity:
    li $v0, 4
    syscall
    
    li $v0, 4		# blank line between entries
    la $a0, newline
    syscall
    
    j loop 		# repeat
    
goodbye:		#--- exit path ---
    li $v0, 4
    la $a0, byeMsg
    syscall
    
exit_program:
    li $v0, 10		# syscall 10 = terminate program
    syscall
    