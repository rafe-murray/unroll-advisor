vmovsd	-8(%r11,%rcx,8), %xmm1
vmovapd	%xmm0, %xmm2
vfmadd231sd	(%r8), %xmm1, %xmm2
vmovsd	%xmm2, (%r9,%rax,8)
vmovsd	(%r11,%rcx,8), %xmm0
vfmadd132sd	1280(%r8), %xmm2, %xmm0
vmovsd	%xmm0, (%r9,%rax,8)
addq	$2, %rcx
addq	$2560, %r8
cmpq	%rcx, %r14
jne	LBB0_8
