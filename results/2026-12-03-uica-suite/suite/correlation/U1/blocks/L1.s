vaddsd	(%rax,%rcx), %xmm1, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
addq	$9600, %rcx
cmpq	$13440000, %rcx
jne	LBB0_6
