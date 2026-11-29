# Mai Duc Tu | 25521996 | Doc mang reading va tinh dien nang 3 thang dau luu vao usage
# Thanh ghi: $s0=&reading, $s1=&usage, $t0-$t1=chi so reading, $t2=dien nang thang
.data
reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
usage:   .space 48

.text
.globl main
main:
  la  $s0, reading
  la  $s1, usage

  lw  $t0, 0($s0)
  lw  $t1, 4($s0)
  sub $t2, $t1, $t0
  sw  $t2, 0($s1)

  lw  $t0, 4($s0)
  lw  $t1, 8($s0)
  sub $t2, $t1, $t0
  sw  $t2, 4($s1)

  lw  $t0, 8($s0)
  lw  $t1, 12($s0)
  sub $t2, $t1, $t0
  sw  $t2, 8($s1)

  li  $v0, 10
  syscall
