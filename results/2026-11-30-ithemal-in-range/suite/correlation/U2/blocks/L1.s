vaddsd	(%rax,%rcx), %xmm1, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
vaddsd	9600(%rax,%rcx), %xmm1, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
addq	$19200, %rcx
cmpq	$13440000, %rcx
jne	LBB0_7
