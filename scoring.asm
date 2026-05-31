# Aesha Purohit
# scoring.asm
# finds empty hole and adds up neighbors

.data
.globl adj
.globl p1ScoreMsg
.globl p2ScoreMsg
.globl cScoreMsg
.globl p1WinMsg
.globl p2WinMsg
.globl cWinMsg
.globl tieMsg

adj:
.word 1,2,-1,-1,-1,-1
.word 2,0,3,4,-1,-1
.word 1,0,4,5,-1,-1
.word 4,1,6,7,-1,-1
.word 3,5,1,2,7,8
.word 4,2,8,9,-1,-1
.word 7,3,10,11,-1,-1
.word 6,8,3,4,11,12
.word 7,9,4,5,12,13
.word 8,5,13,14,-1,-1
.word 11,6,15,16,-1,-1
.word 10,12,6,7,16,17
.word 11,13,7,8,17,18
.word 12,14,8,9,18,19
.word 13,9,19,20,-1,-1
.word 16,10,21,22,-1,-1
.word 15,17,10,11,22,23
.word 16,18,11,12,23,24
.word 17,19,12,13,24,25
.word 18,20,13,14,25,26
.word 19,14,26,27,-1,-1
.word 22,15,-1,-1,-1,-1
.word 21,23,15,16,-1,-1
.word 22,24,16,17,-1,-1
.word 23,25,17,18,-1,-1
.word 24,26,18,19,-1,-1
.word 25,27,19,20,-1,-1
.word 26,20,-1,-1,-1,-1

p1ScoreMsg: .asciiz "\nPlayer 1 score: "
p2ScoreMsg: .asciiz "\nPlayer 2 score: "
cScoreMsg:  .asciiz "\nComputer score: "

p1WinMsg: .asciiz "\nPlayer 1 wins!\n"
p2WinMsg: .asciiz "\nPlayer 2 wins!\n"
cWinMsg:  .asciiz "\nComputer wins!\n"
tieMsg:   .asciiz "\nTie game!\n"

.text
.globl calculateScore

calculateScore:
    addi $sp, $sp, -20
    sw $ra, 16($sp)
    sw $s0, 12($sp)
    sw $s1, 8($sp)
    sw $s2, 4($sp)
    sw $s3, 0($sp)

    li $t0, 0

findHole:
    bge $t0, 28, score_done

    sll $t1, $t0, 2
    la $t2, board
    add $t2, $t2, $t1
    lw $t3, 0($t2)

    beq $t3, 0, foundHole

    addi $t0, $t0, 1
    j findHole

foundHole:
    move $s0, $t0          # hole position
    li $s1, 0              # p1 score
    li $s2, 0              # p2 score
    li $s3, 0              # computer score

    li $t4, 0

adjLoop:
    bge $t4, 6, printScores

    mul $t5, $s0, 6
    add $t5, $t5, $t4
    sll $t5, $t5, 2

    la $t6, adj
    add $t6, $t6, $t5
    lw $t7, 0($t6)

    blt $t7, 0, skip

    sll $t8, $t7, 2
    la $t9, board
    add $t9, $t9, $t8
    lw $t0, 0($t9)

    beq $t0, 0, skip

    ble $t0, 9, addP1
    ble $t0, 19, addP2

    addi $t0, $t0, -20
    add $s3, $s3, $t0
    j skip

addP1:
    add $s1, $s1, $t0
    j skip

addP2:
    addi $t0, $t0, -10
    add $s2, $s2, $t0

skip:
    addi $t4, $t4, 1
    j adjLoop

printScores:
    li $v0, 4
    la $a0, p1ScoreMsg
    syscall

    li $v0, 1
    move $a0, $s1
    syscall

    li $v0, 4
    la $a0, p2ScoreMsg
    syscall

    li $v0, 1
    move $a0, $s2
    syscall

    li $v0, 4
    la $a0, cScoreMsg
    syscall

    li $v0, 1
    move $a0, $s3
    syscall

    move $t0, $s1
    move $t1, $s2
    move $t2, $s3

    blt $t1, $t0, p2Lower
    j checkComp

p2Lower:
    move $t0, $t1

checkComp:
    blt $t2, $t0, compLower
    j winnerCheck

compLower:
    move $t0, $t2

winnerCheck:
    li $t3, 0

    beq $s1, $t0, countP1
    j afterP1
countP1:
    addi $t3, $t3, 1
afterP1:

    beq $s2, $t0, countP2
    j afterP2
countP2:
    addi $t3, $t3, 1
afterP2:

    beq $s3, $t0, countC
    j afterC
countC:
    addi $t3, $t3, 1
afterC:

    bgt $t3, 1, printTie

    beq $s1, $t0, printP1Win
    beq $s2, $t0, printP2Win
    j printCWin

printP1Win:
    li $v0, 4
    la $a0, p1WinMsg
    syscall
    j score_done

printP2Win:
    li $v0, 4
    la $a0, p2WinMsg
    syscall
    j score_done

printCWin:
    li $v0, 4
    la $a0, cWinMsg
    syscall
    j score_done

printTie:
    li $v0, 4
    la $a0, tieMsg
    syscall

score_done:
    lw $s3, 0($sp)
    lw $s2, 4($sp)
    lw $s1, 8($sp)
    lw $s0, 12($sp)
    lw $ra, 16($sp)
    addi $sp, $sp, 20
    jr $ra