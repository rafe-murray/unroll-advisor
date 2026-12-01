vaddsd	(%rax,%rcx), %xmm1, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
vaddsd	9600(%rax,%rcx), %xmm1, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
vaddsd	19200(%rax,%rcx), %xmm1, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
vaddsd	28800(%rax,%rcx), %xmm1, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
addq	$38400, %rcx
cmpq	$13440000, %rcx
jne	LBB0_7
