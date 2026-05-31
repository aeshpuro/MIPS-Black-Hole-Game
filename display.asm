# Aesha Purohit
# display.asm
# prints board

.text
.globl displayBoard

displayBoard:
    addi $sp, $sp, -8
    sw $ra, 4($sp)
    sw $s0, 0($sp)

    li $s0, 0

row1:
    jal printSpace6
    jal printCell
    jal newline

row2:
    jal printSpace5
    jal printCell
    jal printCell
    jal newline

row3:
    jal printSpace4
    jal printCell
    jal printCell
    jal printCell
    jal newline

row4:
    jal printSpace3
    jal printCell
    jal printCell
    jal printCell
    jal printCell
    jal newline

row5:
    jal printSpace2
    jal printCell
    jal printCell
    jal printCell
    jal printCell
    jal printCell
    jal newline

row6:
    jal printSpace1
    jal printCell
    jal printCell
    jal printCell
    jal printCell
    jal printCell
    jal printCell
    jal newline

row7:
    jal printCell
    jal printCell
    jal printCell
    jal printCell
    jal printCell
    jal printCell
    jal printCell
    jal newline

    lw $s0, 0($sp)
    lw $ra, 4($sp)
    addi $sp, $sp, 8
    jr $ra

printCell:
    sll $t1, $s0, 2
    la $t2, board
    add $t2, $t2, $t1
    lw $t3, 0($t2)

    li $t4, '-'

    beq $t3, 0, out
    ble $t3, 9, p1
    ble $t3, 19, p2
    li $t4, 'O'
    j out

p1:
    li $t4, 'X'
    j out

p2:
    li $t4, 'Y'

out:
    li $v0, 11
    move $a0, $t4
    syscall

    li $v0, 11
    li $a0, 32
    syscall

    addi $s0, $s0, 1
    jr $ra

printSpace6:
    li $t6, 6
    j spaceLoop

printSpace5:
    li $t6, 5
    j spaceLoop

printSpace4:
    li $t6, 4
    j spaceLoop

printSpace3:
    li $t6, 3
    j spaceLoop

printSpace2:
    li $t6, 2
    j spaceLoop

printSpace1:
    li $t6, 1
    j spaceLoop

spaceLoop:
    li $v0, 11
    li $a0, 32
    syscall
    addi $t6, $t6, -1
    bgtz $t6, spaceLoop
    jr $ra

newline:
    li $v0, 11
    li $a0, 10
    syscall
    jr $ra