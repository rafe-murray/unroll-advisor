vpbroadcastd	LCPI0_1(%rip), %xmm3
vpsubd	%xmm0, %xmm3, %xmm3
vpbroadcastd	LCPI0_2(%rip), %xmm4
vpsubd	%xmm0, %xmm4, %xmm4
vpbroadcastd	LCPI0_3(%rip), %xmm5
vpsubd	%xmm0, %xmm5, %xmm5
vpbroadcastd	LCPI0_4(%rip), %xmm6
vpsubd	%xmm0, %xmm6, %xmm6
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm4, %ymm4
vcvtdq2pd	%xmm5, %ymm5
vcvtdq2pd	%xmm6, %ymm6
vmovups	%ymm3, -992(%rbx,%rax,8)
vmovups	%ymm4, -960(%rbx,%rax,8)
vmovups	%ymm5, -928(%rbx,%rax,8)
vmovups	%ymm6, -896(%rbx,%rax,8)
vpbroadcastd	LCPI0_5(%rip), %xmm3
vpsubd	%xmm0, %xmm3, %xmm3
vpbroadcastd	LCPI0_6(%rip), %xmm4
vpsubd	%xmm0, %xmm4, %xmm4
vpsubd	%xmm0, %xmm7, %xmm5
vpsubd	%xmm0, %xmm8, %xmm6
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm4, %ymm4
vcvtdq2pd	%xmm5, %ymm5
vcvtdq2pd	%xmm6, %ymm6
vmovups	%ymm3, -864(%rbx,%rax,8)
vmovups	%ymm4, -832(%rbx,%rax,8)
vmovups	%ymm5, -800(%rbx,%rax,8)
vmovups	%ymm6, -768(%rbx,%rax,8)
vpsubd	%xmm0, %xmm9, %xmm3
vpsubd	%xmm0, %xmm10, %xmm4
vpsubd	%xmm0, %xmm11, %xmm5
vpsubd	%xmm0, %xmm12, %xmm6
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm4, %ymm4
vcvtdq2pd	%xmm5, %ymm5
vcvtdq2pd	%xmm6, %ymm6
vmovups	%ymm3, -736(%rbx,%rax,8)
vmovups	%ymm4, -704(%rbx,%rax,8)
vmovups	%ymm5, -672(%rbx,%rax,8)
vmovups	%ymm6, -640(%rbx,%rax,8)
vpsubd	%xmm0, %xmm13, %xmm3
vpsubd	%xmm0, %xmm14, %xmm4
vpsubd	%xmm0, %xmm15, %xmm5
vpsubd	%xmm0, %xmm16, %xmm6
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm4, %ymm4
vcvtdq2pd	%xmm5, %ymm5
vcvtdq2pd	%xmm6, %ymm6
vmovups	%ymm3, -608(%rbx,%rax,8)
vmovups	%ymm4, -576(%rbx,%rax,8)
vmovups	%ymm5, -544(%rbx,%rax,8)
vmovups	%ymm6, -512(%rbx,%rax,8)
vpsubd	%xmm0, %xmm17, %xmm3
vpsubd	%xmm0, %xmm18, %xmm4
vpsubd	%xmm0, %xmm19, %xmm5
vpsubd	%xmm0, %xmm20, %xmm6
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm4, %ymm4
vcvtdq2pd	%xmm5, %ymm5
vcvtdq2pd	%xmm6, %ymm6
vmovups	%ymm3, -480(%rbx,%rax,8)
vmovups	%ymm4, -448(%rbx,%rax,8)
vmovups	%ymm5, -416(%rbx,%rax,8)
vmovups	%ymm6, -384(%rbx,%rax,8)
cmpq	$2044, %rax
je	LBB0_3
vpsubd	%xmm0, %xmm21, %xmm3
vpsubd	%xmm0, %xmm22, %xmm4
vpsubd	%xmm0, %xmm23, %xmm5
vpsubd	%xmm0, %xmm24, %xmm6
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm4, %ymm4
vcvtdq2pd	%xmm5, %ymm5
vcvtdq2pd	%xmm6, %ymm6
vmovups	%ymm3, -352(%rbx,%rax,8)
vmovups	%ymm4, -320(%rbx,%rax,8)
vmovups	%ymm5, -288(%rbx,%rax,8)
vmovups	%ymm6, -256(%rbx,%rax,8)
vpsubd	%xmm0, %xmm25, %xmm3
vpsubd	%xmm0, %xmm26, %xmm4
vpsubd	%xmm0, %xmm27, %xmm5
vpsubd	%xmm0, %xmm28, %xmm6
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm4, %ymm4
vcvtdq2pd	%xmm5, %ymm5
vcvtdq2pd	%xmm6, %ymm6
vmovups	%ymm3, -224(%rbx,%rax,8)
vmovups	%ymm4, -192(%rbx,%rax,8)
vmovups	%ymm5, -160(%rbx,%rax,8)
vmovups	%ymm6, -128(%rbx,%rax,8)
vpsubd	%xmm0, %xmm29, %xmm3
vpsubd	%xmm0, %xmm30, %xmm4
vpsubd	%xmm0, %xmm31, %xmm5
vpsubd	%xmm0, %xmm1, %xmm6
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm4, %ymm4
vcvtdq2pd	%xmm5, %ymm5
vcvtdq2pd	%xmm6, %ymm6
vmovups	%ymm3, -96(%rbx,%rax,8)
vmovups	%ymm4, -64(%rbx,%rax,8)
vmovupd	%ymm5, -32(%rbx,%rax,8)
vmovups	%ymm6, (%rbx,%rax,8)
vpaddd	%xmm2, %xmm0, %xmm0
subq	$-128, %rax
jmp	LBB0_1
