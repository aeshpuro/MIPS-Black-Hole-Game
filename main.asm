# Aesha Purohit
# main.asm
# runs the game

.text
.globl main

main:
    li $v0, 4
    la $a0, startMsg
    syscall

    jal resetBoard   # reset board

game_loop:
    jal displayBoard

    lw $t0, p1Tile
    bgt $t0, 9, end_game

    jal player1Move

    lw $t1, p1Tile
    addi $t1, $t1, 1
    sw $t1, p1Tile

    jal player2Move

    lw $t2, p2Tile
    addi $t2, $t2, 1
    sw $t2, p2Tile

    jal computerMove

    lw $t3, cTile
    addi $t3, $t3, 1
    sw $t3, cTile

    j game_loop

end_game:
    li $v0, 4
    la $a0, endMsg
    syscall

    jal displayBoard
    jal calculateScore

    li $v0, 10
    syscall