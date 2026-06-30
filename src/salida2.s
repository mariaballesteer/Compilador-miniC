	.data
_nueve:
	.word 0
_cero:
	.word 0
_o:
	.word 0
_dos:
	.word 0
_cuatro:
	.word 0
_uno:
	.word 0
_seis:
	.word 0
_a:
	.word 0
_b:
	.word 0
_tres:
	.word 0
$str0:
	.asciiz "\n"
$str1:
	.asciiz " hola "
$str2:
	.asciiz "Escriba un numero: \n"
$str3:
	.asciiz "Hello"
$str4:
	.asciiz "Ana"
$str5:
	.asciiz "Maria"
$str6:
	.asciiz " por "
$str7:
	.asciiz " entre "
$str8:
	.asciiz " mod "
$str9:
	.asciiz "ANA"
$str10:
	.asciiz "MARIA"
$str11:
	.asciiz "Ana Maria"
$str12:
	.asciiz "adios"
	.text
	.globl main
main:
	li $t0,9
	sw $t0,_nueve
	li $t0,0
	sw $t0,_cero
	li $t0,1
	neg $t0,$t0
	sw $t0,_o
	li $t0,2
	sw $t0,_dos
	li $t0,4
	sw $t0,_cuatro
	li $t0,1
	sw $t0,_uno
	li $t0,6
	sw $t0,_seis
	li $t0,3
	sw $t0,_a
	li $t0,1
	sw $t0,_b
	lw $t0,_uno
	li $v0,1
	move $a0,$t0
	syscall
	li $v0,4
	la $a0,$str0
	syscall
	lw $t0,_uno
	li $v0,1
	move $a0,$t0
	syscall
	li $v0,4
	la $a0,$str1
	syscall
	lw $t0,_dos
	li $v0,1
	move $a0,$t0
	syscall
	li $v0,4
	la $a0,$str0
	syscall
	li $v0,4
	la $a0,$str2
	syscall
	li $v0,5
	syscall
	sw $v0,_tres
	lw $t0,_seis
	lw $t1,_dos
	sgt $t0,$t0,$t1
	beqz $t0,$l1
	lw $t1,_seis
	li $v0,1
	move $a0,$t1
	syscall
	li $v0,4
	la $a0,$str0
	syscall
$l1:
	lw $t0,_tres
	lw $t1,_dos
	sgt $t0,$t0,$t1
	beqz $t0,$l2
	lw $t1,_tres
	li $v0,1
	move $a0,$t1
	syscall
	li $v0,4
	la $a0,$str0
	syscall
	b $l3
$l2:
	lw $t1,_uno
	li $v0,1
	move $a0,$t1
	syscall
	li $v0,4
	la $a0,$str0
	syscall
$l3:
	lw $t0,_tres
	lw $t1,_uno
	add $t0,$t0,$t1
	sw $t0,_tres
	lw $t0,_tres
	li $v0,1
	move $a0,$t0
	syscall
	li $v0,4
	la $a0,$str0
	syscall
	li $v0,4
	la $a0,$str3
	syscall
	li $v0,4
	la $a0,$str0
	syscall
$l4:
	lw $t0,_dos
	lw $t1,_nueve
	slt $t0,$t0,$t1
	beqz $t0,$l5
	lw $t1,_dos
	li $v0,1
	move $a0,$t1
	syscall
	li $v0,4
	la $a0,$str0
	syscall
	lw $t1,_dos
	lw $t2,_uno
	add $t1,$t1,$t2
	sw $t1,_dos
	b $l4
$l5:
	li $v0,4
	la $a0,$str4
	syscall
	li $v0,4
	la $a0,$str0
	syscall
$l6:
	lw $t0,_cuatro
	li $v0,1
	move $a0,$t0
	syscall
	li $v0,4
	la $a0,$str0
	syscall
	lw $t0,_cuatro
	lw $t1,_uno
	sub $t0,$t0,$t1
	sw $t0,_cuatro
	lw $t0,_cuatro
	lw $t1,_cero
	sne $t0,$t0,$t1
	beqz $t0,$l7
	b $l6
$l7:
	li $v0,4
	la $a0,$str5
	syscall
	li $v0,4
	la $a0,$str0
	syscall
	lw $t0,_uno
	li $v0,1
	move $a0,$t0
	syscall
	li $v0,4
	la $a0,$str6
	syscall
	lw $t0,_cero
	li $v0,1
	move $a0,$t0
	syscall
	li $v0,4
	la $a0,$str0
	syscall
	lw $t0,_uno
	lw $t1,_cero
	mul $t0,$t0,$t1
	sw $t0,_uno
	lw $t0,_uno
	li $v0,1
	move $a0,$t0
	syscall
	li $v0,4
	la $a0,$str0
	syscall
	lw $t0,_seis
	lw $t1,_a
	sge $t0,$t0,$t1
	beqz $t0,$l8
	lw $t1,_seis
	li $v0,1
	move $a0,$t1
	syscall
	li $v0,4
	la $a0,$str7
	syscall
	lw $t1,_a
	li $v0,1
	move $a0,$t1
	syscall
	li $v0,4
	la $a0,$str0
	syscall
	lw $t1,_seis
	lw $t2,_a
	div $t1,$t1,$t2
	sw $t1,_b
	lw $t1,_b
	li $v0,1
	move $a0,$t1
	syscall
	li $v0,4
	la $a0,$str0
	syscall
$l8:
	lw $t0,_a
	lw $t1,_seis
	sle $t0,$t0,$t1
	beqz $t0,$l9
	lw $t1,_seis
	li $v0,1
	move $a0,$t1
	syscall
	li $v0,4
	la $a0,$str8
	syscall
	lw $t1,_a
	li $v0,1
	move $a0,$t1
	syscall
	li $v0,4
	la $a0,$str0
	syscall
	lw $t1,_seis
	lw $t2,_a
	rem $t1,$t1,$t2
	sw $t1,_seis
	lw $t1,_seis
	li $v0,1
	move $a0,$t1
	syscall
	li $v0,4
	la $a0,$str0
	syscall
$l9:
	li $t0,8
	li $t1,5
	sne $t0,$t0,$t1
	beqz $t0,$l10
	li $t1,5
	li $t2,8
	sub $t1,$t1,$t2
	sw $t1,_cuatro
	lw $t1,_cuatro
	li $v0,1
	move $a0,$t1
	syscall
	li $v0,4
	la $a0,$str0
	syscall
$l10:
	li $t0,7
	li $t1,7
	sge $t0,$t0,$t1
	beqz $t0,$l11
	li $v0,4
	la $a0,$str9
	syscall
	li $v0,4
	la $a0,$str0
	syscall
$l11:
	li $t0,5
	li $t1,5
	sle $t0,$t0,$t1
	beqz $t0,$l12
	li $v0,4
	la $a0,$str10
	syscall
	li $v0,4
	la $a0,$str0
	syscall
$l12:
	li $t0,6
	li $t1,6
	seq $t0,$t0,$t1
	beqz $t0,$l13
	li $v0,4
	la $a0,$str11
	syscall
	li $v0,4
	la $a0,$str0
	syscall
$l13:
	lw $t0,_nueve
	lw $t1,_o
	add $t0,$t0,$t1
	sw $t0,_o
	lw $t0,_o
	li $v0,1
	move $a0,$t0
	syscall
	li $v0,4
	la $a0,$str0
	syscall
	li $v0,4
	la $a0,$str12
	syscall
	li $v0,4
	la $a0,$str0
	syscall
	li $v0, 10
	syscall
