vmovsd	(%r8,%rcx), %xmm2
vmovsd	(%r11,%rdi,8), %xmm3
vfnmadd213sd	-28800(%rsi,%rcx), %xmm2, %xmm3
vmovsd	%xmm3, -28800(%rsi,%rcx)
vmovsd	9600(%r8,%rcx), %xmm2
vmovsd	(%r11,%rdi,8), %xmm3
vfnmadd213sd	-19200(%rsi,%rcx), %xmm2, %xmm3
vmovsd	%xmm3, -19200(%rsi,%rcx)
vmovsd	19200(%r8,%rcx), %xmm2
vmovsd	(%r11,%rdi,8), %xmm3
vfnmadd213sd	-9600(%rsi,%rcx), %xmm2, %xmm3
vmovsd	%xmm3, -9600(%rsi,%rcx)
vmovsd	28800(%r8,%rcx), %xmm2
vmovsd	(%r11,%rdi,8), %xmm3
vfnmadd213sd	(%rsi,%rcx), %xmm2, %xmm3
vmovsd	%xmm3, (%rsi,%rcx)
addq	$38400, %rcx
cmpq	$9600000, %rcx
jne	LBB0_21
