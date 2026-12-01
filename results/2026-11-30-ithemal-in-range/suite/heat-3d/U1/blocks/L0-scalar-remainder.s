leal	(%r14,%rbx), %edi
vcvtsi2sd	%edi, %xmm31, %xmm11
vmulsd	%xmm0, %xmm11, %xmm11
vdivsd	%xmm1, %xmm11, %xmm11
vmovsd	%xmm11, -32(%r13,%r12)
vmovsd	%xmm11, -32(%rsi,%r12)
leal	-1(%r14,%rbx), %edi
vcvtsi2sd	%edi, %xmm31, %xmm11
vmulsd	%xmm0, %xmm11, %xmm11
vdivsd	%xmm1, %xmm11, %xmm11
vmovsd	%xmm11, -24(%r13,%r12)
vmovsd	%xmm11, -24(%rsi,%r12)
leal	-2(%r14,%rbx), %edi
vcvtsi2sd	%edi, %xmm31, %xmm11
vmulsd	%xmm0, %xmm11, %xmm11
vdivsd	%xmm1, %xmm11, %xmm11
vmovsd	%xmm11, -16(%r13,%r12)
vmovsd	%xmm11, -16(%rsi,%r12)
leal	-3(%r14,%rbx), %edi
vcvtsi2sd	%edi, %xmm31, %xmm11
vmulsd	%xmm0, %xmm11, %xmm11
vdivsd	%xmm1, %xmm11, %xmm11
vmovsd	%xmm11, -8(%r13,%r12)
vmovsd	%xmm11, -8(%rsi,%r12)
leal	-4(%r14,%rbx), %edi
vcvtsi2sd	%edi, %xmm31, %xmm11
vmulsd	%xmm0, %xmm11, %xmm11
vdivsd	%xmm1, %xmm11, %xmm11
vmovsd	%xmm11, (%r13,%r12)
vmovsd	%xmm11, (%rsi,%r12)
addq	$40, %r12
addq	$-5, %rbx
jne	LBB0_4
