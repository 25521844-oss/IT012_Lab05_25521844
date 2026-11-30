#25521844 Nguyen Ngoc Bao THy
.data
usage_arr: .word 95, 110, 140, 165, 205, 240, 255, 230, 185, 150, 120, 100
mt:  .asciiz "Tong: "
.text
.globl main
main:
    la   $a0, usage_arr
    li   $a1, 12
    jal  sum_rec
    add  $t0, $v0, $zero
    li   $v0, 4
    la   $a0, mt
    syscall
    li   $v0, 1
    add  $a0, $t0, $zero
    syscall
    li   $v0, 10
    syscall

sum_rec:
    bne  $a1, $zero, rec 
    li   $v0, 0           
    jr   $ra
rec:
    addi $sp, $sp, -8
    sw   $ra, 4($sp)
    sw   $s0, 0($sp)
    lw   $s0, 0($a0)     
    addi $a0, $a0, 4      
    addi $a1, $a1, -1   
    jal  sum_rec        
    add  $v0, $v0, $s0   
    lw   $s0, 0($sp)
    lw   $ra, 4($sp)
    addi $sp, $sp, 8
    jr   $ra
