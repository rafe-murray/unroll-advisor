vmovsd	(%rdi,%rbx), %xmm1
vfmadd132sd	-144000(%r10,%rbx), %xmm0, %xmm1
vmovsd	%xmm1, (%r8,%r11,8)
vmovsd	9600(%rdi,%rbx), %xmm0
vfmadd132sd	-134400(%r10,%rbx), %xmm1, %xmm0
vmovsd	%xmm0, (%r8,%r11,8)
vmovsd	19200(%rdi,%rbx), %xmm1
vfmadd132sd	-124800(%r10,%rbx), %xmm0, %xmm1
vmovsd	%xmm1, (%r8,%r11,8)
vmovsd	28800(%rdi,%rbx), %xmm0
vfmadd132sd	-115200(%r10,%rbx), %xmm1, %xmm0
vmovsd	%xmm0, (%r8,%r11,8)
vmovsd	38400(%rdi,%rbx), %xmm1
vfmadd132sd	-105600(%r10,%rbx), %xmm0, %xmm1
vmovsd	%xmm1, (%r8,%r11,8)
vmovsd	48000(%rdi,%rbx), %xmm0
vfmadd132sd	-96000(%r10,%rbx), %xmm1, %xmm0
vmovsd	%xmm0, (%r8,%r11,8)
vmovsd	57600(%rdi,%rbx), %xmm1
vfmadd132sd	-86400(%r10,%rbx), %xmm0, %xmm1
vmovsd	%xmm1, (%r8,%r11,8)
vmovsd	67200(%rdi,%rbx), %xmm0
vfmadd132sd	-76800(%r10,%rbx), %xmm1, %xmm0
vmovsd	%xmm0, (%r8,%r11,8)
cmpq	$13363200, %rbx
je	LBB0_24
vmovsd	76800(%rdi,%rbx), %xmm1
vfmadd231sd	-67200(%r10,%rbx), %xmm1, %xmm0
vmovsd	%xmm0, (%r8,%r11,8)
vmovsd	86400(%rdi,%rbx), %xmm1
vfmadd132sd	-57600(%r10,%rbx), %xmm0, %xmm1
vmovsd	%xmm1, (%r8,%r11,8)
vmovsd	96000(%rdi,%rbx), %xmm0
vfmadd132sd	-48000(%r10,%rbx), %xmm1, %xmm0
vmovsd	%xmm0, (%r8,%r11,8)
vmovsd	105600(%rdi,%rbx), %xmm1
vfmadd132sd	-38400(%r10,%rbx), %xmm0, %xmm1
vmovsd	%xmm1, (%r8,%r11,8)
vmovsd	115200(%rdi,%rbx), %xmm0
vfmadd132sd	-28800(%r10,%rbx), %xmm1, %xmm0
vmovsd	%xmm0, (%r8,%r11,8)
vmovsd	124800(%rdi,%rbx), %xmm1
vfmadd132sd	-19200(%r10,%rbx), %xmm0, %xmm1
vmovsd	%xmm1, (%r8,%r11,8)
vmovsd	134400(%rdi,%rbx), %xmm2
vfmadd132sd	-9600(%r10,%rbx), %xmm1, %xmm2
vmovsd	%xmm2, (%r8,%r11,8)
vmovsd	144000(%rdi,%rbx), %xmm0
vfmadd132sd	(%r10,%rbx), %xmm2, %xmm0
vmovsd	%xmm0, (%r8,%r11,8)
addq	$153600, %rbx
jmp	LBB0_28
