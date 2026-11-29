# Mai Duc Tu | 25521996 | Nhap dien nang tieu thu va phan bac gia dien theo Bang 6
# Thanh ghi: $s0=dien nang (kWh), $s1=bac dien (1..4), $t0=co so sanh
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
nl:     .asciiz "\n"

.text
.globl main
main:
  li  $v0, 4
  la  $a0, prompt
  syscall

  li  $v0, 5
  syscall
  add $s0, $v0, $zero

  slti $t0, $s0, 101
  bne  $t0, $zero, Bac1
  slti $t0, $s0, 151
  bne  $t0, $zero, Bac2
  slti $t0, $s0, 201
  bne  $t0, $zero, Bac3
  addi $s1, $zero, 4
  j    InKQ

Bac1:
  addi $s1, $zero, 1
  j    InKQ
Bac2:
  addi $s1, $zero, 2
  j    InKQ
Bac3:
  addi $s1, $zero, 3

InKQ:
  li  $v0, 4
  la  $a0, msg
  syscall

  li  $v0, 1
  add $a0, $s1, $zero
  syscall

  li  $v0, 4
  la  $a0, nl
  syscall

  li  $v0, 10
  syscall
