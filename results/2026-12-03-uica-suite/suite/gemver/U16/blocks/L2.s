vmulsd	(%rsi), %xmm0, %xmm2
vfmadd132sd	-120(%r12,%rdx,8), %xmm1, %xmm2
vmovsd	%xmm2, (%r14,%rax,8)
vmulsd	16000(%rsi), %xmm0, %xmm1
vfmadd132sd	-112(%r12,%rdx,8), %xmm2, %xmm1
vmovsd	%xmm1, (%r14,%rax,8)
vmulsd	32000(%rsi), %xmm0, %xmm2
vfmadd132sd	-104(%r12,%rdx,8), %xmm1, %xmm2
vmovsd	%xmm2, (%r14,%rax,8)
vmulsd	48000(%rsi), %xmm0, %xmm1
vfmadd132sd	-96(%r12,%rdx,8), %xmm2, %xmm1
vmovsd	%xmm1, (%r14,%rax,8)
vmulsd	64000(%rsi), %xmm0, %xmm2
vfmadd132sd	-88(%r12,%rdx,8), %xmm1, %xmm2
vmovsd	%xmm2, (%r14,%rax,8)
vmulsd	80000(%rsi), %xmm0, %xmm1
vfmadd132sd	-80(%r12,%rdx,8), %xmm2, %xmm1
vmovsd	%xmm1, (%r14,%rax,8)
vmulsd	96000(%rsi), %xmm0, %xmm2
vfmadd132sd	-72(%r12,%rdx,8), %xmm1, %xmm2
vmovsd	%xmm2, (%r14,%rax,8)
vmulsd	112000(%rsi), %xmm0, %xmm1
vfmadd132sd	-64(%r12,%rdx,8), %xmm2, %xmm1
vmovsd	%xmm1, (%r14,%rax,8)
vmulsd	128000(%rsi), %xmm0, %xmm2
vfmadd132sd	-56(%r12,%rdx,8), %xmm1, %xmm2
vmovsd	%xmm2, (%r14,%rax,8)
vmulsd	144000(%rsi), %xmm0, %xmm1
vfmadd132sd	-48(%r12,%rdx,8), %xmm2, %xmm1
vmovsd	%xmm1, (%r14,%rax,8)
vmulsd	160000(%rsi), %xmm0, %xmm2
vfmadd132sd	-40(%r12,%rdx,8), %xmm1, %xmm2
vmovsd	%xmm2, (%r14,%rax,8)
vmulsd	176000(%rsi), %xmm0, %xmm1
vfmadd132sd	-32(%r12,%rdx,8), %xmm2, %xmm1
vmovsd	%xmm1, (%r14,%rax,8)
vmulsd	192000(%rsi), %xmm0, %xmm2
vfmadd132sd	-24(%r12,%rdx,8), %xmm1, %xmm2
vmovsd	%xmm2, (%r14,%rax,8)
vmulsd	208000(%rsi), %xmm0, %xmm1
vfmadd132sd	-16(%r12,%rdx,8), %xmm2, %xmm1
vmovsd	%xmm1, (%r14,%rax,8)
vmulsd	224000(%rsi), %xmm0, %xmm2
vfmadd132sd	-8(%r12,%rdx,8), %xmm1, %xmm2
vmovsd	%xmm2, (%r14,%rax,8)
vmulsd	240000(%rsi), %xmm0, %xmm1
vfmadd132sd	(%r12,%rdx,8), %xmm2, %xmm1
vmovsd	%xmm1, (%r14,%rax,8)
addq	$256000, %rsi
addq	$16, %rdx
cmpq	$2015, %rdx
jne	LBB0_12
