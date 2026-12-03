vpbroadcastd	%r9d, %xmm25
vpaddd	%xmm0, %xmm25, %xmm25
vcvtudq2pd	%xmm25, %xmm25
vfmadd213pd	%xmm1, %xmm24, %xmm25
vdivpd	%xmm2, %xmm25, %xmm25
vmovlpd	%xmm25, -8(%rsi,%r9,8)
vmovhpd	%xmm25, -8(%rdi,%r9,8)
leal	1(%r9), %r10d
vpbroadcastd	%r10d, %xmm25
vpaddd	%xmm0, %xmm25, %xmm25
vcvtudq2pd	%xmm25, %xmm25
vfmadd213pd	%xmm1, %xmm24, %xmm25
vdivpd	%xmm2, %xmm25, %xmm25
vmovlpd	%xmm25, (%rsi,%r9,8)
vmovhpd	%xmm25, (%rdi,%r9,8)
addq	$2, %r9
cmpq	$1300, %r9
jne	LBB0_3
