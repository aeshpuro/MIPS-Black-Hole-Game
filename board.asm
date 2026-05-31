# Aesha Purohit
# board.asm
# handles board setup and basic operations

.data
.globl board
.globl boardSize
.globl p1Tile
.globl p2Tile
.globl cTile
.globl startMsg
.globl endMsg

board: .space 112          # 28 cells (4 bytes each)
boardSize: .word 28

p1Tile: .word 1
p2Tile: .word 11
cTile:  .word 21

startMsg: .asciiz "\n=== BLACK HOLE GAME ===\n"
endMsg:   .asciiz "\n=== GAME OVER ===\n"

.text
.globl resetBoard
.globl isEmpty
.globl placeTile

# reset all board cells to 0
resetBoard:
    li $t0, 0              # index = 0

reset_loop:
    bge $t0, 28, done_reset

    sll $t1, $t0, 2        # index * 4
    la $t2, board
    add $t2, $t2, $t1

    sw $zero, 0($t2)       # set board[i] = 0

    addi $t0, $t0, 1
    j reset_loop

done_reset:
    jr $ra


# check if a position is empty
# input: $a0 = index
# output: $v0 = 1 if empty, 0 if not
isEmpty:
    blt $a0, 0, not_empty
    bge $a0, 28, not_empty

    sll $t1, $a0, 2
    la $t2, board
    add $t2, $t2, $t1
    lw $t3, 0($t2)

    beq $t3, 0, empty

not_empty:
    li $v0, 0
    jr $ra

empty:
    li $v0, 1
    jr $ra


# place tile into board
# input: $a0 = index, $a1 = tile value
placeTile:
    sll $t1, $a0, 2
    la $t2, board
    add $t2, $t2, $t1

    sw $a1, 0($t2)         # board[index] = tile

    jr $ra