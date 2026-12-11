vpbroadcastd	%edi, %xmm11
vpaddd	%xmm0, %xmm11, %xmm11
vcvtudq2pd	%xmm11, %xmm11
vfmadd213pd	%xmm1, %xmm10, %xmm11
vdivpd	%xmm2, %xmm11, %xmm11
vmovlpd	%xmm11, (%r15,%rdi,8)
vmovhpd	%xmm11, (%rsi,%rdi,8)
leal	1(%rdi), %r8d
vpbroadcastd	%r8d, %xmm11
vpaddd	%xmm0, %xmm11, %xmm11
vcvtudq2pd	%xmm11, %xmm11
vfmadd213pd	%xmm1, %xmm10, %xmm11
vdivpd	%xmm2, %xmm11, %xmm11
vmovlpd	%xmm11, 8(%r15,%rdi,8)
vmovhpd	%xmm11, 8(%rsi,%rdi,8)
addq	$2, %rdi
cmpq	$1300, %rdi
jne	LBB0_3
