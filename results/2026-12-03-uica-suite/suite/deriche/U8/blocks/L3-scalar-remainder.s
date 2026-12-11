vmovss	-28(%r9,%r14,4), %xmm6
vaddss	-28(%r10,%r14,4), %xmm6, %xmm6
vmovss	%xmm6, -28(%r11,%r14,4)
vmovss	-24(%r9,%r14,4), %xmm6
vaddss	-24(%r10,%r14,4), %xmm6, %xmm6
vmovss	%xmm6, -24(%r11,%r14,4)
vmovss	-20(%r9,%r14,4), %xmm6
vaddss	-20(%r10,%r14,4), %xmm6, %xmm6
vmovss	%xmm6, -20(%r11,%r14,4)
vmovss	-16(%r9,%r14,4), %xmm6
vaddss	-16(%r10,%r14,4), %xmm6, %xmm6
vmovss	%xmm6, -16(%r11,%r14,4)
vmovss	-12(%r9,%r14,4), %xmm6
vaddss	-12(%r10,%r14,4), %xmm6, %xmm6
vmovss	%xmm6, -12(%r11,%r14,4)
vmovss	-8(%r9,%r14,4), %xmm6
vaddss	-8(%r10,%r14,4), %xmm6, %xmm6
vmovss	%xmm6, -8(%r11,%r14,4)
vmovss	-4(%r9,%r14,4), %xmm6
vaddss	-4(%r10,%r14,4), %xmm6, %xmm6
vmovss	%xmm6, -4(%r11,%r14,4)
vmovss	(%r9,%r14,4), %xmm6
vaddss	(%r10,%r14,4), %xmm6, %xmm6
vmovss	%xmm6, (%r11,%r14,4)
addq	$8, %r14
cmpq	$2160, %r14
jne	LBB0_20
