    .data
A:  .word 1,2,3,4,5,6,7,8,9
    .word 10,11,12,13,14,15,16
B:  .word 11,22,33,44,55,66,77
    .word 88,99,111,122,133
    .word 144,155,166
C:  .word 0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0

    .text
main:
    addi s1, zero, 0
    addi s2, zero, 16
    addi x1, zero, 3
    la s3, A
    la s4, B
    la s5, C
    
loop: 
    sub t0, s2, s1
    blt t0, x1, cleanup_loop

    lw t1, 0(s3)
    lw t2, 0(s4)
    lw t3, 4(s3)
    lw t4, 4(s4)
    lw t5, 8(s3)
    lw t6, 8(s4)

    mul t2, t2, t1
    add t2, t2, t1
    mul t4, t4, t3
    add t4, t4, t3
    mul t6, t6, t5
    add t6, t6, t5

    sw t2, 0(s5)
    sw t4, 4(s5)
    sw t6, 8(s5)

    addi s1, s1, 3
    addi s3, s3, 12
    addi s4, s4, 12
    addi s5, s5, 12
    j loop

cleanup_loop:
    beq s1, s2, end
    lw t1, 0(s3)
    lw t2, 0(s4)
    mul t3, t2, t1
    add t3, t3, t1
    sw t3, 0(s5)
    addi s1, s1, 1
    addi s3, s3, 4
    addi s4, s4, 4
    addi s5, s5, 4
    j cleanup_loop

end:
    addi a7, zero, 10
    ecall
