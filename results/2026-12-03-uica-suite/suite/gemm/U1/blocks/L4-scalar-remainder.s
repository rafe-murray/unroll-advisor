vmulsd	(%r9,%rax,8), %xmm1, %xmm2
vmovsd	-32(%r11,%rbx,8), %xmm3
vfmadd213sd	-32(%rsi,%rbx,8), %xmm2, %xmm3
vmovsd	%xmm3, -32(%rsi,%rbx,8)
vmulsd	(%r9,%rax,8), %xmm1, %xmm2
vmovsd	-24(%r11,%rbx,8), %xmm3
vfmadd213sd	-24(%rsi,%rbx,8), %xmm2, %xmm3
vmovsd	%xmm3, -24(%rsi,%rbx,8)
vmulsd	(%r9,%rax,8), %xmm1, %xmm2
vmovsd	-16(%r11,%rbx,8), %xmm3
vfmadd213sd	-16(%rsi,%rbx,8), %xmm2, %xmm3
vmovsd	%xmm3, -16(%rsi,%rbx,8)
vmulsd	(%r9,%rax,8), %xmm1, %xmm2
vmovsd	-8(%r11,%rbx,8), %xmm3
vfmadd213sd	-8(%rsi,%rbx,8), %xmm2, %xmm3
vmovsd	%xmm3, -8(%rsi,%rbx,8)
vmulsd	(%r9,%rax,8), %xmm1, %xmm2
vmovsd	(%r11,%rbx,8), %xmm3
vfmadd213sd	(%rsi,%rbx,8), %xmm2, %xmm3
vmovsd	%xmm3, (%rsi,%rbx,8)
addq	$5, %rbx
cmpq	$1100, %rbx
jne	LBB0_24
