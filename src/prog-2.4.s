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
    addi s1, zero, 0   # i = 0
    addi s2, zero, 16  # value of N
    la s3, A           # base of A
    la s4, B           # base of B
    la s5, C           # base of C
    
loop: 
    # Loop unrolling com fator 4 e reordenação de instruções
    # Bloco de Load
    lw t1, 0(s3)      # a0 = A[i]
    lw t2, 0(s4)      # b0 = B[i]
    lw t3, 4(s3)      # a1 = A[i+1]
    lw t4, 4(s4)      # b1 = B[i+1]
    lw t5, 8(s3)      # a2 = A[i+2]
    lw t6, 8(s4)      # b2 = B[i+2]
    lw a0, 12(s3)     # a3 = A[i+3]
    lw a1, 12(s4)     # b3 = B[i+3]

    # Bloco de Cálculo (intercalado com atualização de ponteiros)
    mul t2, t2, t1    # b0 * a0
    mul t4, t4, t3    # b1 * a1
    add t2, t2, t1    # res0
    mul t6, t6, t5    # b2 * a2
    add t4, t4, t3    # res1
    mul a1, a1, a0    # b3 * a3
    add t6, t6, t5    # res2
    add a1, a1, a0    # res3

    # Bloco de Store e atualização final de ponteiros
    sw t2, 0(s5)      # C[i]
    sw t4, 4(s5)      # C[i+1]
    sw t6, 8(s5)      # C[i+2]
    sw a1, 12(s5)     # C[i+3]
    addi s1, s1, 4    # i += 4
    addi s3, s3, 16   # A_ptr += 16
    addi s4, s4, 16   # B_ptr += 16
    addi s5, s5, 16   # C_ptr += 16
    bne s1, s2, loop
    
end:
    addi a7, zero, 10
    ecall             # Exit (syscall)