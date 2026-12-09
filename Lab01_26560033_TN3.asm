# Name: Doan Nguyen Khoi
# Student ID: 26560033
# Purpose: Experiment 3 (Step 3.3) - Read four consecutive electricity meter readings and print monthly and total usage.

# Register Plan:
# $s0: reading0 (start of month 1)
# $s1: reading1 (start of month 2)
# $s2: reading2 (start of month 3)
# $s3: reading3 (end of month 3)
# $t0: usage1   (reading1 - reading0)
# $t1: usage2   (reading2 - reading1)
# $t2: usage3   (reading3 - reading2)
# $t3: total    (usage1 + usage2 + usage3)

.data
prompt: .asciiz "Enter reading (kWh): "
m1:     .asciiz "Month 1: "
m2:     .asciiz "Month 2: "
m3:     .asciiz "Month 3: "
tot:    .asciiz "Total:   "
nl:     .asciiz "\n"

.text
.globl main
main:
    # --- Read reading0 into $s0 ---
    li   $v0, 4
    la   $a0, prompt
    syscall
    li   $v0, 5
    syscall
    add  $s0, $v0, $zero

    # --- Read reading1 into $s1 ---
    li   $v0, 4
    la   $a0, prompt
    syscall
    li   $v0, 5
    syscall
    add  $s1, $v0, $zero

    # --- Read reading2 into $s2 ---
    li   $v0, 4
    la   $a0, prompt
    syscall
    li   $v0, 5
    syscall
    add  $s2, $v0, $zero

    # --- Read reading3 into $s3 ---
    li   $v0, 4
    la   $a0, prompt
    syscall
    li   $v0, 5
    syscall
    add  $s3, $v0, $zero

    # --- Compute monthly and total usage ---
    sub  $t0, $s1, $s0       # usage1 = reading1 - reading0
    sub  $t1, $s2, $s1       # usage2 = reading2 - reading1
    sub  $t2, $s3, $s2       # usage3 = reading3 - reading2
    add  $t3, $t0, $t1       # total = usage1 + usage2
    add  $t3, $t3, $t2       # total = total + usage3

    # --- Print Month 1 usage ---
    li   $v0, 4
    la   $a0, m1
    syscall
    li   $v0, 1
    add  $a0, $t0, $zero
    syscall
    li   $v0, 4
    la   $a0, nl
    syscall

    # --- Print Month 2 usage ---
    li   $v0, 4
    la   $a0, m2
    syscall
    li   $v0, 1
    add  $a0, $t1, $zero
    syscall
    li   $v0, 4
    la   $a0, nl
    syscall

    # --- Print Month 3 usage ---
    li   $v0, 4
    la   $a0, m3
    syscall
    li   $v0, 1
    add  $a0, $t2, $zero
    syscall
    li   $v0, 4
    la   $a0, nl
    syscall

    # --- Print Total usage ---
    li   $v0, 4
    la   $a0, tot
    syscall
    li   $v0, 1
    add  $a0, $t3, $zero
    syscall
    li   $v0, 4
    la   $a0, nl
    syscall

    # --- Exit program ---
    li   $v0, 10
    syscall
