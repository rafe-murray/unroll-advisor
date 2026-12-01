vmovsd	(%r8,%rax), %xmm2
vmovsd	(%r11,%rdi,8), %xmm3
vfnmadd213sd	-28800(%r15,%rax), %xmm2, %xmm3
vmovsd	%xmm3, -28800(%r15,%rax)
vmovsd	9600(%r8,%rax), %xmm2
vmovsd	(%r11,%rdi,8), %xmm3
vfnmadd213sd	-19200(%r15,%rax), %xmm2, %xmm3
vmovsd	%xmm3, -19200(%r15,%rax)
vmovsd	19200(%r8,%rax), %xmm2
vmovsd	(%r11,%rdi,8), %xmm3
vfnmadd213sd	-9600(%r15,%rax), %xmm2, %xmm3
vmovsd	%xmm3, -9600(%r15,%rax)
vmovsd	28800(%r8,%rax), %xmm2
vmovsd	(%r11,%rdi,8), %xmm3
vfnmadd213sd	(%r15,%rax), %xmm2, %xmm3
vmovsd	%xmm3, (%r15,%rax)
addq	$38400, %rax
cmpq	$9600000, %rax
jne	LBB0_26
