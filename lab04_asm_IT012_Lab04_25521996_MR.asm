# Mai Duc Tu | 25521996 | Dem so thang tieu thu dien theo 4 bac gia
# Thanh ghi: $s0=&reading, $s1=&usage, $s2=i, $s3=so lan lap, $s7=&cnt, $t0-$t6=tam
.data
mb:      .asciiz "Bac "
m2:      .asciiz ": "
nl:      .asciiz "\n"
reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
usage:   .space 48
cnt:     .word 0, 0, 0, 0

.text
.globl main
main:
  la   $s0, reading
  la   $s1, usage
  addi $s2, $zero, 0
  addi $s3, $zero, 12

CalcLoop:
  beq  $s2, $s3, CountInit
  sll  $t1, $s2, 2
  add  $t2, $s0, $t1
  lw   $t3, 0($t2)
  lw   $t4, 4($t2)
  sub  $t5, $t4, $t3
  add  $t6, $s1, $t1
  sw   $t5, 0($t6)
  addi $s2, $s2, 1
  j    CalcLoop

CountInit:
  la   $s7, cnt
  addi $s2, $zero, 0

CountLoop:
  beq  $s2, $s3, PrintInit
  sll  $t1, $s2, 2
  add  $t2, $s1, $t1
  lw   $t3, 0($t2)

  slti $t0, $t3, 101
  bne  $t0, $zero, Idx0
  slti $t0, $t3, 151
  bne  $t0, $zero, Idx1
  slti $t0, $t3, 201
  bne  $t0, $zero, Idx2
  addi $t4, $zero, 3
  j    IncCnt
Idx0:
  addi $t4, $zero, 0
  j    IncCnt
Idx1:
  addi $t4, $zero, 1
  j    IncCnt
Idx2:
  addi $t4, $zero, 2

IncCnt:
  sll  $t4, $t4, 2
  add  $t4, $s7, $t4
  lw   $t5, 0($t4)
  addi $t5, $t5, 1
  sw   $t5, 0($t4)

  addi $s2, $s2, 1
  j    CountLoop

PrintInit:
  addi $s2, $zero, 0
  addi $s3, $zero, 4

PrintLoop:
  beq  $s2, $s3, Done
  sll  $t1, $s2, 2
  add  $t2, $s7, $t1
  lw   $t3, 0($t2)

  li   $v0, 4
  la   $a0, mb
  syscall
  li   $v0, 1
  addi $a0, $s2, 1
  syscall
  li   $v0, 4
  la   $a0, m2
  syscall
  li   $v0, 1
  add  $a0, $t3, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall

  addi $s2, $s2, 1
  j    PrintLoop

Done:
  li   $v0, 10
  syscall
