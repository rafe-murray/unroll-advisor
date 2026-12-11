vpbroadcastd	%r9d, %xmm11
vpaddd	%xmm0, %xmm11, %xmm11
vcvtudq2pd	%xmm11, %xmm11
vfmadd213pd	%xmm1, %xmm10, %xmm11
vdivpd	%xmm2, %xmm11, %xmm11
vmovlpd	%xmm11, -8(%rsi,%r9,8)
vmovhpd	%xmm11, -8(%rdi,%r9,8)
leal	1(%r9), %r10d
vpbroadcastd	%r10d, %xmm11
vpaddd	%xmm0, %xmm11, %xmm11
vcvtudq2pd	%xmm11, %xmm11
vfmadd213pd	%xmm1, %xmm10, %xmm11
vdivpd	%xmm2, %xmm11, %xmm11
vmovlpd	%xmm11, (%rsi,%r9,8)
vmovhpd	%xmm11, (%rdi,%r9,8)
addq	$2, %r9
cmpq	$1300, %r9
jne	LBB0_3
