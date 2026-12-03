vpbroadcastd	%r9d, %xmm17
vpaddd	%xmm0, %xmm17, %xmm17
vcvtudq2pd	%xmm17, %xmm17
vfmadd213pd	%xmm1, %xmm16, %xmm17
vdivpd	%xmm2, %xmm17, %xmm17
vmovlpd	%xmm17, -8(%rsi,%r9,8)
vmovhpd	%xmm17, -8(%rdi,%r9,8)
leal	1(%r9), %r10d
vpbroadcastd	%r10d, %xmm17
vpaddd	%xmm0, %xmm17, %xmm17
vcvtudq2pd	%xmm17, %xmm17
vfmadd213pd	%xmm1, %xmm16, %xmm17
vdivpd	%xmm2, %xmm17, %xmm17
vmovlpd	%xmm17, (%rsi,%r9,8)
vmovhpd	%xmm17, (%rdi,%r9,8)
addq	$2, %r9
cmpq	$1300, %r9
jne	LBB0_3
