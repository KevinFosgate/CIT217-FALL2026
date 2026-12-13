# File: difference_between_address_and_value.asm
# Author: Kevin Fosgate
# Purpose: show the difference between an address and a value
.data
.align 2
score:       .word 10
bonus:       .word 7
resultLabel: .asciiz "Updated score: "
newline:     .asciiz "\n"
.text
.globl main
main:
    la $t0, score	# $t0 = address of score
    lw $t1, 0($t0)	# load score value
    lw $t3, 4($t0)	# load bonus; offset 4 because each word is 4 bytes
    add $t1, $t1, $t3	# score + bonus
    sw $t1, 0($t0)	# store result back to score
    lw $t2, 0($t0)	# reload score
    la $a0, resultLabel
    li $v0, 4
    syscall
    move $a0, $t2
    li $v0, 1
    syscall
    la $a0, newline
    li $v0, 4
    syscall
    li $v0, 10
    syscall
