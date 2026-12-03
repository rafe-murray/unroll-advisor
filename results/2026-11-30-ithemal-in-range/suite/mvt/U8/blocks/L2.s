vmovsd	(%rsi), %xmm1
vfmadd231sd	-56(%r13,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r15,%rax,8)
vmovsd	16000(%rsi), %xmm1
vfmadd132sd	-48(%r13,%rdx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r15,%rax,8)
vmovsd	32000(%rsi), %xmm0
vfmadd132sd	-40(%r13,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r15,%rax,8)
vmovsd	48000(%rsi), %xmm1
vfmadd132sd	-32(%r13,%rdx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r15,%rax,8)
vmovsd	64000(%rsi), %xmm0
vfmadd132sd	-24(%r13,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r15,%rax,8)
vmovsd	80000(%rsi), %xmm1
vfmadd132sd	-16(%r13,%rdx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r15,%rax,8)
vmovsd	96000(%rsi), %xmm2
vfmadd132sd	-8(%r13,%rdx,8), %xmm1, %xmm2
vmovsd	%xmm2, (%r15,%rax,8)
vmovsd	112000(%rsi), %xmm0
vfmadd132sd	(%r13,%rdx,8), %xmm2, %xmm0
vmovsd	%xmm0, (%r15,%rax,8)
addq	$128000, %rsi
addq	$8, %rdx
cmpq	$2007, %rdx
jne	LBB0_11
