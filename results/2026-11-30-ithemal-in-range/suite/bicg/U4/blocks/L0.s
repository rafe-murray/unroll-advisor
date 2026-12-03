vpaddd	%xmm1, %xmm0, %xmm18
vpaddd	%xmm2, %xmm0, %xmm19
vcvtdq2pd	%xmm0, %ymm20
vcvtdq2pd	%xmm18, %ymm18
vpaddd	%xmm3, %xmm0, %xmm21
vcvtdq2pd	%xmm19, %ymm19
vcvtdq2pd	%xmm21, %ymm21
vdivpd	%ymm4, %ymm20, %ymm20
vdivpd	%ymm4, %ymm18, %ymm18
vdivpd	%ymm4, %ymm19, %ymm19
vmovupd	%ymm20, -480(%r12,%rax,8)
vmovupd	%ymm18, -448(%r12,%rax,8)
vdivpd	%ymm4, %ymm21, %ymm18
vmovupd	%ymm19, -416(%r12,%rax,8)
vmovupd	%ymm18, -384(%r12,%rax,8)
vpaddd	%xmm5, %xmm0, %xmm18
vpaddd	%xmm6, %xmm0, %xmm19
vpaddd	%xmm7, %xmm0, %xmm20
vcvtdq2pd	%xmm18, %ymm18
vcvtdq2pd	%xmm19, %ymm19
vpaddd	%xmm8, %xmm0, %xmm21
vcvtdq2pd	%xmm20, %ymm20
vcvtdq2pd	%xmm21, %ymm21
vdivpd	%ymm4, %ymm18, %ymm18
vdivpd	%ymm4, %ymm19, %ymm19
vdivpd	%ymm4, %ymm20, %ymm20
vmovupd	%ymm18, -352(%r12,%rax,8)
vmovupd	%ymm19, -320(%r12,%rax,8)
vdivpd	%ymm4, %ymm21, %ymm18
vmovupd	%ymm20, -288(%r12,%rax,8)
vmovupd	%ymm18, -256(%r12,%rax,8)
cmpq	$1916, %rax
je	LBB0_3
vpaddd	%xmm9, %xmm0, %xmm18
vpaddd	%xmm10, %xmm0, %xmm19
vpaddd	%xmm11, %xmm0, %xmm20
vpaddd	%xmm12, %xmm0, %xmm21
vcvtdq2pd	%xmm18, %ymm18
vcvtdq2pd	%xmm19, %ymm19
vcvtdq2pd	%xmm20, %ymm20
vcvtdq2pd	%xmm21, %ymm21
vdivpd	%ymm4, %ymm18, %ymm18
vdivpd	%ymm4, %ymm19, %ymm19
vdivpd	%ymm4, %ymm20, %ymm20
vdivpd	%ymm4, %ymm21, %ymm21
vmovupd	%ymm18, -224(%r12,%rax,8)
vmovupd	%ymm19, -192(%r12,%rax,8)
vmovupd	%ymm20, -160(%r12,%rax,8)
vmovupd	%ymm21, -128(%r12,%rax,8)
vpaddd	%xmm13, %xmm0, %xmm18
vpaddd	%xmm14, %xmm0, %xmm19
vpaddd	%xmm15, %xmm0, %xmm20
vpaddd	%xmm16, %xmm0, %xmm21
vcvtdq2pd	%xmm18, %ymm18
vcvtdq2pd	%xmm19, %ymm19
vcvtdq2pd	%xmm20, %ymm20
vcvtdq2pd	%xmm21, %ymm21
vdivpd	%ymm4, %ymm18, %ymm18
vdivpd	%ymm4, %ymm19, %ymm19
vdivpd	%ymm4, %ymm20, %ymm20
vdivpd	%ymm4, %ymm21, %ymm21
vmovupd	%ymm18, -96(%r12,%rax,8)
vmovupd	%ymm19, -64(%r12,%rax,8)
vmovupd	%ymm20, -32(%r12,%rax,8)
vmovupd	%ymm21, (%r12,%rax,8)
vpaddd	%xmm17, %xmm0, %xmm0
addq	$64, %rax
jmp	LBB0_1
