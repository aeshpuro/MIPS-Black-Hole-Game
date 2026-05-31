# computer.asm
# random move

.text
.globl computerMove

computerMove:
    addi $sp, $sp, -4
    sw $ra, 0($sp)

try:
    li $v0, 42
    li $a1, 28
    syscall

    move $t0, $a0

    sll $t1, $t0, 2
    la $t2, board
    add $t2, $t2, $t1
    lw $t3, 0($t2)

    bne $t3, 0, try      # if taken, try again

    lw $t5, cTile
    sw $t5, 0($t2)

    lw $ra, 0($sp)
    addi $sp, $sp, 4
    jr $ra