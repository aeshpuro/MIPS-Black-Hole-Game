# Aesha Purohit
# input.asm
# gets input

.data
p1Prompt: .asciiz "Player 1 enter position (1-28): "
p2Prompt: .asciiz "Player 2 enter position (1-28): "
errorMsg: .asciiz "Invalid or taken, try again\n"

.text
.globl player1Move
.globl player2Move
.globl validateMove

player1Move:
    addi $sp, $sp, -4
    sw $ra, 0($sp)

p1_again:
    li $v0, 4
    la $a0, p1Prompt
    syscall

    li $v0, 5
    syscall

    addi $t0, $v0, -1   # convert to index

    move $a0, $t0
    jal validateMove

    beq $v0, 0, p1_again

    lw $t5, p1Tile

    sll $t1, $t0, 2
    la $t2, board
    add $t2, $t2, $t1
    sw $t5, 0($t2)      # place tile

    lw $ra, 0($sp)
    addi $sp, $sp, 4
    jr $ra


player2Move:
    addi $sp, $sp, -4
    sw $ra, 0($sp)

p2_again:
    li $v0, 4
    la $a0, p2Prompt
    syscall

    li $v0, 5
    syscall

    addi $t0, $v0, -1

    move $a0, $t0
    jal validateMove

    beq $v0, 0, p2_again

    lw $t5, p2Tile

    sll $t1, $t0, 2
    la $t2, board
    add $t2, $t2, $t1
    sw $t5, 0($t2)

    lw $ra, 0($sp)
    addi $sp, $sp, 4
    jr $ra


validateMove:
    blt $a0, 0, bad
    bge $a0, 28, bad

    sll $t1, $a0, 2
    la $t2, board
    add $t2, $t2, $t1
    lw $t3, 0($t2)

    bne $t3, 0, bad   # already taken

    li $v0, 1
    jr $ra

bad:
    li $v0, 4
    la $a0, errorMsg
    syscall

    li $v0, 0
    jr $ra