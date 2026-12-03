vpsubd	%xmm0, %xmm1, %xmm18
vpsubd	%xmm0, %xmm2, %xmm19
vpsubd	%xmm0, %xmm3, %xmm20
vpsubd	%xmm0, %xmm4, %xmm21
vcvtdq2pd	%xmm18, %ymm18
vcvtdq2pd	%xmm19, %ymm19
vcvtdq2pd	%xmm20, %ymm20
vcvtdq2pd	%xmm21, %ymm21
vmovups	%ymm18, -480(%rbx,%rax,8)
vmovups	%ymm19, -448(%rbx,%rax,8)
vmovups	%ymm20, -416(%rbx,%rax,8)
vmovups	%ymm21, -384(%rbx,%rax,8)
cmpq	$2044, %rax
je	LBB0_3
vpsubd	%xmm0, %xmm5, %xmm18
vpsubd	%xmm0, %xmm6, %xmm19
vpsubd	%xmm0, %xmm7, %xmm20
vpsubd	%xmm0, %xmm8, %xmm21
vcvtdq2pd	%xmm18, %ymm18
vcvtdq2pd	%xmm19, %ymm19
vcvtdq2pd	%xmm20, %ymm20
vcvtdq2pd	%xmm21, %ymm21
vmovups	%ymm18, -352(%rbx,%rax,8)
vmovups	%ymm19, -320(%rbx,%rax,8)
vmovups	%ymm20, -288(%rbx,%rax,8)
vmovups	%ymm21, -256(%rbx,%rax,8)
vpsubd	%xmm0, %xmm9, %xmm18
vpsubd	%xmm0, %xmm10, %xmm19
vpsubd	%xmm0, %xmm11, %xmm20
vpsubd	%xmm0, %xmm12, %xmm21
vcvtdq2pd	%xmm18, %ymm18
vcvtdq2pd	%xmm19, %ymm19
vcvtdq2pd	%xmm20, %ymm20
vcvtdq2pd	%xmm21, %ymm21
vmovups	%ymm18, -224(%rbx,%rax,8)
vmovups	%ymm19, -192(%rbx,%rax,8)
vmovups	%ymm20, -160(%rbx,%rax,8)
vmovups	%ymm21, -128(%rbx,%rax,8)
vpsubd	%xmm0, %xmm13, %xmm18
vpsubd	%xmm0, %xmm14, %xmm19
vpsubd	%xmm0, %xmm15, %xmm20
vpsubd	%xmm0, %xmm16, %xmm21
vcvtdq2pd	%xmm18, %ymm18
vcvtdq2pd	%xmm19, %ymm19
vcvtdq2pd	%xmm20, %ymm20
vcvtdq2pd	%xmm21, %ymm21
vmovups	%ymm18, -96(%rbx,%rax,8)
vmovups	%ymm19, -64(%rbx,%rax,8)
vmovups	%ymm20, -32(%rbx,%rax,8)
vmovups	%ymm21, (%rbx,%rax,8)
vpaddd	%xmm17, %xmm0, %xmm0
addq	$64, %rax
jmp	LBB0_1
