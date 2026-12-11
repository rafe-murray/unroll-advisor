movl	%eax, %edx
imulq	$1374389535, %rdx, %rdx
shrq	$37, %rdx
imull	$100, %edx, %edx
movl	%eax, %esi
subl	%edx, %esi
vcvtsi2sd	%esi, %xmm15, %xmm0
vdivsd	%xmm10, %xmm0, %xmm0
vmovsd	%xmm0, (%r15,%rcx)
addq	$8, %rcx
incl	%eax
movq	%r13, %rdx
addq	%rcx, %rdx
jne	LBB0_21
