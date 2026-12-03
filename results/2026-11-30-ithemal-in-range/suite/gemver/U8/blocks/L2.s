vmulsd	(%rsi), %xmm0, %xmm2
vfmadd231sd	-56(%rdi,%rdx,8), %xmm2, %xmm1
vmovsd	%xmm1, (%r14,%rax,8)
vmulsd	16000(%rsi), %xmm0, %xmm2
vfmadd132sd	-48(%rdi,%rdx,8), %xmm1, %xmm2
vmovsd	%xmm2, (%r14,%rax,8)
vmulsd	32000(%rsi), %xmm0, %xmm1
vfmadd132sd	-40(%rdi,%rdx,8), %xmm2, %xmm1
vmovsd	%xmm1, (%r14,%rax,8)
vmulsd	48000(%rsi), %xmm0, %xmm2
vfmadd132sd	-32(%rdi,%rdx,8), %xmm1, %xmm2
vmovsd	%xmm2, (%r14,%rax,8)
vmulsd	64000(%rsi), %xmm0, %xmm1
vfmadd132sd	-24(%rdi,%rdx,8), %xmm2, %xmm1
vmovsd	%xmm1, (%r14,%rax,8)
vmulsd	80000(%rsi), %xmm0, %xmm2
vfmadd132sd	-16(%rdi,%rdx,8), %xmm1, %xmm2
vmovsd	%xmm2, (%r14,%rax,8)
vmulsd	96000(%rsi), %xmm0, %xmm3
vfmadd132sd	-8(%rdi,%rdx,8), %xmm2, %xmm3
vmovsd	%xmm3, (%r14,%rax,8)
vmulsd	112000(%rsi), %xmm0, %xmm1
vfmadd132sd	(%rdi,%rdx,8), %xmm3, %xmm1
vmovsd	%xmm1, (%r14,%rax,8)
addq	$128000, %rsi
addq	$8, %rdx
cmpq	$2007, %rdx
jne	LBB0_12
