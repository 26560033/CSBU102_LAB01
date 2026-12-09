# Name: Doan Nguyen Khoi
# Student ID: 26560033
# Purpose: Experiment 1 - Explore MIPS registers, $zero immutability, and program counter increments.

.text
.globl main
main:
    addi $t0, $zero, 12      # $t0 = $zero + 12
    addi $t1, $zero, 30      # $t1 = $zero + 30
    add  $t2, $t0, $t1       # $t2 = $t0 + $t1 (42)
    addi $zero, $zero, 5     # Attempt to modify $zero (remains 0)
    add  $t3, $zero, $t2     # $t3 = $zero + $t2 (42)

    li   $v0, 10             # Exit program
    syscall
