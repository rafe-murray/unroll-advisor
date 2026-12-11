vmovsd	(%rsi), %xmm1
vmovapd	%xmm0, %xmm2
vfmadd231sd	(%r14,%rcx,8), %xmm1, %xmm2
movq	%rcx, %rdi
xorq	%rbx, %rdi
vmovsd	(%rax,%rdi,8), %xmm0
vfmadd132sd	8(%r14,%rcx,8), %xmm2, %xmm0
addq	$2, %rcx
addq	$-16, %rsi
cmpq	%rcx, %rdx
jne	LBB0_7
