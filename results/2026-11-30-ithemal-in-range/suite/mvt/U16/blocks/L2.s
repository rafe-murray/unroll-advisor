vmovsd	(%rsi), %xmm1
vfmadd132sd	-120(%r13,%rdx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r15,%rax,8)
vmovsd	16000(%rsi), %xmm0
vfmadd132sd	-112(%r13,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r15,%rax,8)
vmovsd	32000(%rsi), %xmm1
vfmadd132sd	-104(%r13,%rdx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r15,%rax,8)
vmovsd	48000(%rsi), %xmm0
vfmadd132sd	-96(%r13,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r15,%rax,8)
vmovsd	64000(%rsi), %xmm1
vfmadd132sd	-88(%r13,%rdx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r15,%rax,8)
vmovsd	80000(%rsi), %xmm0
vfmadd132sd	-80(%r13,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r15,%rax,8)
vmovsd	96000(%rsi), %xmm1
vfmadd132sd	-72(%r13,%rdx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r15,%rax,8)
vmovsd	112000(%rsi), %xmm0
vfmadd132sd	-64(%r13,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r15,%rax,8)
vmovsd	128000(%rsi), %xmm1
vfmadd132sd	-56(%r13,%rdx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r15,%rax,8)
vmovsd	144000(%rsi), %xmm0
vfmadd132sd	-48(%r13,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r15,%rax,8)
vmovsd	160000(%rsi), %xmm1
vfmadd132sd	-40(%r13,%rdx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r15,%rax,8)
vmovsd	176000(%rsi), %xmm0
vfmadd132sd	-32(%r13,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r15,%rax,8)
vmovsd	192000(%rsi), %xmm1
vfmadd132sd	-24(%r13,%rdx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r15,%rax,8)
vmovsd	208000(%rsi), %xmm0
vfmadd132sd	-16(%r13,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r15,%rax,8)
vmovsd	224000(%rsi), %xmm1
vfmadd132sd	-8(%r13,%rdx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r15,%rax,8)
vmovsd	240000(%rsi), %xmm0
vfmadd132sd	(%r13,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r15,%rax,8)
addq	$256000, %rsi
addq	$16, %rdx
cmpq	$2015, %rdx
jne	LBB0_11
