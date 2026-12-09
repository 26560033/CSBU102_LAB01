# Name: Doan Nguyen Khoi
# Student ID: 26560033
# Purpose: Experiment 2 - Compute monthly and total household electricity usage (Step 2.3) and translate arithmetic expressions (Step 2.4).

# Register Plan (Step 2.3):
# $s0: reading0 (start of month 1 = 1200 kWh)
# $s1: reading1 (start of month 2 = 1350 kWh)
# $s2: reading2 (start of month 3 = 1475 kWh)
# $s3: reading3 (end of month 3   = 1640 kWh)
# $t0: usage1   (energy used in month 1 = 150 kWh)
# $t1: usage2   (energy used in month 2 = 125 kWh)
# $t2: usage3   (energy used in month 3 = 165 kWh)
# $t3: total    (usage1 + usage2 + usage3 = 440 kWh)

.text
.globl main
main:
    # --- Step 2.3: Energy used by a household ---
    addi $s0, $zero, 1200    # reading0 = 1200
    addi $s1, $zero, 1350    # reading1 = 1350
    addi $s2, $zero, 1475    # reading2 = 1475
    addi $s3, $zero, 1640    # reading3 = 1640

    sub  $t0, $s1, $s0       # usage1 = reading1 - reading0 (150)
    sub  $t1, $s2, $s1       # usage2 = reading2 - reading1 (125)
    sub  $t2, $s3, $s2       # usage3 = reading3 - reading2 (165)
    add  $t3, $t0, $t1       # total = usage1 + usage2
    add  $t3, $t3, $t2       # total = total + usage3 (440)

    li   $v0, 10             # Exit program
    syscall
