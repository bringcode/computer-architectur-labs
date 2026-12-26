.text
.global main

main:
	addi $t0, $zero, 0
	addi $t1, $zero, 0
	
	addi $sp, $sp, -8
	
	addi $t0, $t0, 3
	addi $t1, $t1, 4
	sw $t0, 0($sp)
	sw $t1, 4($sp)
	
	addi $s0, $sp, 0
	addi $s1, $sp, 4
	
	addi $a0, $s0, 0
	addi $a1, $s1, 0
	addi $a2, $zero, 1
	
	jal dot_product
	
	addi $sp, $sp, 8
	
	j end


dot_product:
	addi $t0, $zero, 0
	slt $t1, $t0, $a2
	beq $t1, $zero, else
	addi $t4, $zero, 0
for:	lw $t1, 0($a0)
	lw $t2, 0($a1)
	mul $t3, $t1, $t2
	add $t4, $t4, $t3
	
	lw $t1, 4($a0)
	lw $t2, 4($a1)
	mul $t3, $t1, $t2
	add $t4, $t4, $t3
	
	lw $t1, 8($a0)
	lw $t2, 8($a1)
	mul $t3, $t1, $t2
	add $t4, $t4, $t3
	
	lw $t1, 12($a0)
	lw $t2, 12($a1)
	mul $t3, $t1, $t2
	add $t4, $t4, $t3
	
	addi $a0, $a0, 16
	addi $a1, $a1, 16
	addi $t0, $t0, 4
	slt $t1, $t0, $a2
	bne $t1, $zero, for
	
else:	add $v0, $zero, $t4
	jr $ra


end:
	j end
