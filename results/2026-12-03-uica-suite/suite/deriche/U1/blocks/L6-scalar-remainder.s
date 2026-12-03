vmovss	-28(%rdi,%r11,4), %xmm0
vaddss	-28(%r8,%r11,4), %xmm0, %xmm0
vmovss	%xmm0, -28(%r9,%r11,4)
vmovss	-24(%rdi,%r11,4), %xmm0
vaddss	-24(%r8,%r11,4), %xmm0, %xmm0
vmovss	%xmm0, -24(%r9,%r11,4)
vmovss	-20(%rdi,%r11,4), %xmm0
vaddss	-20(%r8,%r11,4), %xmm0, %xmm0
vmovss	%xmm0, -20(%r9,%r11,4)
vmovss	-16(%rdi,%r11,4), %xmm0
vaddss	-16(%r8,%r11,4), %xmm0, %xmm0
vmovss	%xmm0, -16(%r9,%r11,4)
vmovss	-12(%rdi,%r11,4), %xmm0
vaddss	-12(%r8,%r11,4), %xmm0, %xmm0
vmovss	%xmm0, -12(%r9,%r11,4)
vmovss	-8(%rdi,%r11,4), %xmm0
vaddss	-8(%r8,%r11,4), %xmm0, %xmm0
vmovss	%xmm0, -8(%r9,%r11,4)
vmovss	-4(%rdi,%r11,4), %xmm0
vaddss	-4(%r8,%r11,4), %xmm0, %xmm0
vmovss	%xmm0, -4(%r9,%r11,4)
vmovss	(%rdi,%r11,4), %xmm0
vaddss	(%r8,%r11,4), %xmm0, %xmm0
vmovss	%xmm0, (%r9,%r11,4)
addq	$8, %r11
cmpq	$2160, %r11
jne	LBB0_48
