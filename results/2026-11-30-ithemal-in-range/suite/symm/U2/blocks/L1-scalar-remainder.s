movl	%eax, %edi
imulq	$1374389535, %rdi, %rdi
shrq	$37, %rdi
imull	$100, %edi, %edi
movl	%eax, %r8d
subl	%edi, %r8d
vcvtsi2sd	%r8d, %xmm31, %xmm0
vdivsd	%xmm8, %xmm0, %xmm0
vmovsd	%xmm0, 8(%rdx,%rsi,8)
incq	%rsi
incl	%eax
cmpq	%rsi, %rcx
jne	LBB0_19
