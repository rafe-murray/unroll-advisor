vmovsd	(%r8,%rbx), %xmm2
vmovsd	(%r11,%rdi,8), %xmm3
vfnmadd213sd	-28800(%rsi,%rbx), %xmm2, %xmm3
vmovsd	%xmm3, -28800(%rsi,%rbx)
vmovsd	9600(%r8,%rbx), %xmm2
vmovsd	(%r11,%rdi,8), %xmm3
vfnmadd213sd	-19200(%rsi,%rbx), %xmm2, %xmm3
vmovsd	%xmm3, -19200(%rsi,%rbx)
vmovsd	19200(%r8,%rbx), %xmm2
vmovsd	(%r11,%rdi,8), %xmm3
vfnmadd213sd	-9600(%rsi,%rbx), %xmm2, %xmm3
vmovsd	%xmm3, -9600(%rsi,%rbx)
vmovsd	28800(%r8,%rbx), %xmm2
vmovsd	(%r11,%rdi,8), %xmm3
vfnmadd213sd	(%rsi,%rbx), %xmm2, %xmm3
vmovsd	%xmm3, (%rsi,%rbx)
addq	$38400, %rbx
cmpq	$9600000, %rbx
jne	LBB0_22
