vpbroadcastd	%r9d, %xmm13
vpaddd	%xmm0, %xmm13, %xmm13
vcvtudq2pd	%xmm13, %xmm13
vfmadd213pd	%xmm1, %xmm12, %xmm13
vdivpd	%xmm2, %xmm13, %xmm13
vmovlpd	%xmm13, -8(%rsi,%r9,8)
vmovhpd	%xmm13, -8(%rdi,%r9,8)
leal	1(%r9), %r10d
vpbroadcastd	%r10d, %xmm13
vpaddd	%xmm0, %xmm13, %xmm13
vcvtudq2pd	%xmm13, %xmm13
vfmadd213pd	%xmm1, %xmm12, %xmm13
vdivpd	%xmm2, %xmm13, %xmm13
vmovlpd	%xmm13, (%rsi,%r9,8)
vmovhpd	%xmm13, (%rdi,%r9,8)
addq	$2, %r9
cmpq	$1300, %r9
jne	LBB0_3
