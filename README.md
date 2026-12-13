# CIT217 Computer Organization
# Fall 2026

## Introduction
This repository contains MIPS assembly programs I wrote for CIT-217, a course that introduces the organization and architecture of computer systems, including digital logic, data representation, CPU instructions and the memory hierarchy. The programs practice solving math equations, handling input and output and using flow control and working with procedures in MIPS assembly.

## Program Overview
- Hello_World.asm: My first MIPS program, which prints "Hello world" to the console.
- echo_integer.asm: Prompts the user for an integer and prints it back to the console.
- output_name.asm: Prompts the user to type a string, stores it in memory and prints it back.
- Fibonacci.asm: Calculates the first twelve Fibonacci numbers, stores them in an array and prints them using a procedure.
- Multiply_By_15.asm: Multiplies an integer by 15 using shifts and addition, then checks the result against mult and mflo.
- Part_A_Polynomial_Expression.asm: Reads a value for x and calculates x³ + 2x² + 3x + 4.
- Part_B_Expression_With_Integer_Division.asm: Reads x and y and calculates (4x/3) × y using integer division.
- Twos_Complement.asm: Finds the two's complement of an integer using XOR and addition.
- difference_between_address_and_value.asm: Shows the difference between an address and a value by loading two words from memory, adding them and storing the updated score.
- triple_number.asm: Triples a number set in the code (6 or 9) by calling a TripleValue procedure that uses only addition.
- NumberAnalyzer.asm: Repeatedly reads integers and reports whether each is positive, negative or zero and even or odd, until the user enters 9999.

## What I Learned
I learned how shifting bits left multiplies a number by powers of 2, so multiplying by 15 can be done with shifts and addition. I also practiced using syscall for input and output and storing values in registers and memory.

## Reflection
One challenge was thinking through each step that a high-level language would normally handle for me, such as the order of operations in integer division. I would like to explore procedures and arrays further.
