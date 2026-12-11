vpaddd	%xmm1, %xmm0, %xmm5
vcvtdq2pd	%xmm5, %ymm5
vdivpd	%ymm2, %ymm5, %ymm5
vmovupd	%ymm5, (%rbx,%rax,8)
vpaddd	%xmm3, %xmm0, %xmm5
vcvtdq2pd	%xmm5, %ymm5
vdivpd	%ymm2, %ymm5, %ymm5
vmovupd	%ymm5, (%r14,%rax,8)
addq	$4, %rax
vpaddd	%xmm4, %xmm0, %xmm0
cmpq	$2000, %rax
jne	LBB0_2
