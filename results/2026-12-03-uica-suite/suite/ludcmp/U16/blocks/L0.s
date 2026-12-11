vmovupd	%ymm1, -2016(%r15,%rax,8)
vmovupd	%ymm1, -1984(%r15,%rax,8)
vmovupd	%ymm1, -1952(%r15,%rax,8)
vmovupd	%ymm1, -1920(%r15,%rax,8)
vmovupd	%ymm1, -2016(%r12,%rax,8)
vmovupd	%ymm1, -1984(%r12,%rax,8)
vmovupd	%ymm1, -1952(%r12,%rax,8)
vmovupd	%ymm1, -1920(%r12,%rax,8)
vpmovqd	%ymm0, %xmm11
vpcmpeqd	%xmm4, %xmm4, %xmm4
vpsubd	%xmm4, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -2016(%rbx,%rax,8)
vpaddd	LCPI0_1(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1984(%rbx,%rax,8)
vpaddd	LCPI0_2(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1952(%rbx,%rax,8)
vpaddd	LCPI0_3(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1920(%rbx,%rax,8)
vmovupd	%ymm1, -1888(%r15,%rax,8)
vmovupd	%ymm1, -1856(%r15,%rax,8)
vmovupd	%ymm1, -1824(%r15,%rax,8)
vmovupd	%ymm1, -1792(%r15,%rax,8)
vmovupd	%ymm1, -1888(%r12,%rax,8)
vmovupd	%ymm1, -1856(%r12,%rax,8)
vmovupd	%ymm1, -1824(%r12,%rax,8)
vmovupd	%ymm1, -1792(%r12,%rax,8)
vpaddd	LCPI0_7(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1888(%rbx,%rax,8)
vpaddd	LCPI0_8(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1856(%rbx,%rax,8)
vpaddd	LCPI0_9(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1824(%rbx,%rax,8)
vpaddd	LCPI0_10(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1792(%rbx,%rax,8)
vmovupd	%ymm1, -1760(%r15,%rax,8)
vmovupd	%ymm1, -1728(%r15,%rax,8)
vmovupd	%ymm1, -1696(%r15,%rax,8)
vmovupd	%ymm1, -1664(%r15,%rax,8)
vmovupd	%ymm1, -1760(%r12,%rax,8)
vmovupd	%ymm1, -1728(%r12,%rax,8)
vmovupd	%ymm1, -1696(%r12,%rax,8)
vmovupd	%ymm1, -1664(%r12,%rax,8)
vpaddd	LCPI0_11(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1760(%rbx,%rax,8)
vpaddd	LCPI0_12(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1728(%rbx,%rax,8)
vpaddd	LCPI0_13(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1696(%rbx,%rax,8)
vpaddd	LCPI0_14(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1664(%rbx,%rax,8)
vmovupd	%ymm1, -1632(%r15,%rax,8)
vmovupd	%ymm1, -1600(%r15,%rax,8)
vmovupd	%ymm1, -1568(%r15,%rax,8)
vmovupd	%ymm1, -1536(%r15,%rax,8)
vmovupd	%ymm1, -1632(%r12,%rax,8)
vmovupd	%ymm1, -1600(%r12,%rax,8)
vmovupd	%ymm1, -1568(%r12,%rax,8)
vmovupd	%ymm1, -1536(%r12,%rax,8)
vpaddd	LCPI0_15(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1632(%rbx,%rax,8)
vpaddd	LCPI0_16(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1600(%rbx,%rax,8)
vpaddd	LCPI0_17(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1568(%rbx,%rax,8)
vpaddd	LCPI0_18(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1536(%rbx,%rax,8)
vmovupd	%ymm1, -1504(%r15,%rax,8)
vmovupd	%ymm1, -1472(%r15,%rax,8)
vmovupd	%ymm1, -1440(%r15,%rax,8)
vmovupd	%ymm1, -1408(%r15,%rax,8)
vmovupd	%ymm1, -1504(%r12,%rax,8)
vmovupd	%ymm1, -1472(%r12,%rax,8)
vmovupd	%ymm1, -1440(%r12,%rax,8)
vmovupd	%ymm1, -1408(%r12,%rax,8)
vpaddd	LCPI0_19(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1504(%rbx,%rax,8)
vpaddd	LCPI0_20(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1472(%rbx,%rax,8)
vpaddd	LCPI0_21(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1440(%rbx,%rax,8)
vpaddd	LCPI0_22(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1408(%rbx,%rax,8)
vmovupd	%ymm1, -1376(%r15,%rax,8)
vmovupd	%ymm1, -1344(%r15,%rax,8)
vmovupd	%ymm1, -1312(%r15,%rax,8)
vmovupd	%ymm1, -1280(%r15,%rax,8)
vmovupd	%ymm1, -1376(%r12,%rax,8)
vmovupd	%ymm1, -1344(%r12,%rax,8)
vmovupd	%ymm1, -1312(%r12,%rax,8)
vmovupd	%ymm1, -1280(%r12,%rax,8)
vpaddd	LCPI0_23(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1376(%rbx,%rax,8)
vpaddd	LCPI0_24(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1344(%rbx,%rax,8)
vpaddd	LCPI0_25(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1312(%rbx,%rax,8)
vpaddd	LCPI0_26(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1280(%rbx,%rax,8)
vmovupd	%ymm1, -1248(%r15,%rax,8)
vmovupd	%ymm1, -1216(%r15,%rax,8)
vmovupd	%ymm1, -1184(%r15,%rax,8)
vmovupd	%ymm1, -1152(%r15,%rax,8)
vmovupd	%ymm1, -1248(%r12,%rax,8)
vmovupd	%ymm1, -1216(%r12,%rax,8)
vmovupd	%ymm1, -1184(%r12,%rax,8)
vmovupd	%ymm1, -1152(%r12,%rax,8)
vpaddd	LCPI0_27(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1248(%rbx,%rax,8)
vpaddd	LCPI0_28(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1216(%rbx,%rax,8)
vpaddd	LCPI0_29(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1184(%rbx,%rax,8)
vpaddd	LCPI0_30(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1152(%rbx,%rax,8)
vmovupd	%ymm1, -1120(%r15,%rax,8)
vmovupd	%ymm1, -1088(%r15,%rax,8)
vmovupd	%ymm1, -1056(%r15,%rax,8)
vmovupd	%ymm1, -1024(%r15,%rax,8)
vmovupd	%ymm1, -1120(%r12,%rax,8)
vmovupd	%ymm1, -1088(%r12,%rax,8)
vmovupd	%ymm1, -1056(%r12,%rax,8)
vmovupd	%ymm1, -1024(%r12,%rax,8)
vpaddd	LCPI0_31(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1120(%rbx,%rax,8)
vpaddd	LCPI0_32(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1088(%rbx,%rax,8)
vpaddd	LCPI0_33(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1056(%rbx,%rax,8)
vpaddd	LCPI0_34(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -1024(%rbx,%rax,8)
vmovupd	%ymm1, -992(%r15,%rax,8)
vmovupd	%ymm1, -960(%r15,%rax,8)
vmovupd	%ymm1, -928(%r15,%rax,8)
vmovupd	%ymm1, -896(%r15,%rax,8)
vmovupd	%ymm1, -992(%r12,%rax,8)
vmovupd	%ymm1, -960(%r12,%rax,8)
vmovupd	%ymm1, -928(%r12,%rax,8)
vmovupd	%ymm1, -896(%r12,%rax,8)
vpaddd	LCPI0_35(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -992(%rbx,%rax,8)
vpaddd	LCPI0_36(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -960(%rbx,%rax,8)
vpaddd	LCPI0_37(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -928(%rbx,%rax,8)
vpaddd	LCPI0_38(%rip){1to4}, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -896(%rbx,%rax,8)
vmovupd	%ymm1, -864(%r15,%rax,8)
vmovupd	%ymm1, -832(%r15,%rax,8)
vmovupd	%ymm1, -800(%r15,%rax,8)
vmovupd	%ymm1, -768(%r15,%rax,8)
vmovupd	%ymm1, -864(%r12,%rax,8)
vmovupd	%ymm1, -832(%r12,%rax,8)
vmovupd	%ymm1, -800(%r12,%rax,8)
vmovupd	%ymm1, -768(%r12,%rax,8)
vpaddd	%xmm14, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -864(%rbx,%rax,8)
vpaddd	%xmm15, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -832(%rbx,%rax,8)
vpaddd	%xmm16, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -800(%rbx,%rax,8)
vpaddd	%xmm17, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -768(%rbx,%rax,8)
vmovupd	%ymm1, -736(%r15,%rax,8)
vmovupd	%ymm1, -704(%r15,%rax,8)
vmovupd	%ymm1, -672(%r15,%rax,8)
vmovupd	%ymm1, -640(%r15,%rax,8)
vmovupd	%ymm1, -736(%r12,%rax,8)
vmovupd	%ymm1, -704(%r12,%rax,8)
vmovupd	%ymm1, -672(%r12,%rax,8)
vmovupd	%ymm1, -640(%r12,%rax,8)
vpaddd	%xmm18, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -736(%rbx,%rax,8)
vpaddd	%xmm19, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -704(%rbx,%rax,8)
vpaddd	%xmm20, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -672(%rbx,%rax,8)
vpaddd	%xmm21, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -640(%rbx,%rax,8)
vmovupd	%ymm1, -608(%r15,%rax,8)
vmovupd	%ymm1, -576(%r15,%rax,8)
vmovupd	%ymm1, -544(%r15,%rax,8)
vmovupd	%ymm1, -512(%r15,%rax,8)
vmovupd	%ymm1, -608(%r12,%rax,8)
vmovupd	%ymm1, -576(%r12,%rax,8)
vmovupd	%ymm1, -544(%r12,%rax,8)
vmovupd	%ymm1, -512(%r12,%rax,8)
vpaddd	%xmm22, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -608(%rbx,%rax,8)
vpaddd	%xmm23, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -576(%rbx,%rax,8)
vpaddd	%xmm24, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -544(%rbx,%rax,8)
vpaddd	%xmm25, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -512(%rbx,%rax,8)
vmovupd	%ymm1, -480(%r15,%rax,8)
vmovupd	%ymm1, -448(%r15,%rax,8)
vmovupd	%ymm1, -416(%r15,%rax,8)
vmovupd	%ymm1, -384(%r15,%rax,8)
vmovupd	%ymm1, -480(%r12,%rax,8)
vmovupd	%ymm1, -448(%r12,%rax,8)
vmovupd	%ymm1, -416(%r12,%rax,8)
vmovupd	%ymm1, -384(%r12,%rax,8)
vpaddd	%xmm26, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -480(%rbx,%rax,8)
vpaddd	%xmm27, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -448(%rbx,%rax,8)
vpaddd	%xmm28, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -416(%rbx,%rax,8)
vpaddd	%xmm29, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm6, %ymm4, %ymm4
vmulpd	%ymm7, %ymm4, %ymm4
vaddpd	%ymm4, %ymm8, %ymm4
vmovupd	%ymm4, -384(%rbx,%rax,8)
cmpq	$2044, %rax
je	LBB0_6
vmovupd	%ymm1, -352(%r15,%rax,8)
vmovupd	%ymm1, -320(%r15,%rax,8)
vmovupd	%ymm1, -288(%r15,%rax,8)
vmovupd	%ymm1, -256(%r15,%rax,8)
vmovupd	%ymm1, -352(%r12,%rax,8)
vmovupd	%ymm1, -320(%r12,%rax,8)
vmovupd	%ymm1, -288(%r12,%rax,8)
vmovupd	%ymm1, -256(%r12,%rax,8)
vpaddd	LCPI0_55(%rip){1to4}, %xmm11, %xmm4
vpaddd	LCPI0_56(%rip){1to4}, %xmm11, %xmm12
vpaddd	LCPI0_57(%rip){1to4}, %xmm11, %xmm31
vpaddd	LCPI0_58(%rip){1to4}, %xmm11, %xmm13
vcvtdq2pd	%xmm4, %ymm4
vcvtdq2pd	%xmm12, %ymm12
vcvtdq2pd	%xmm31, %ymm31
vcvtdq2pd	%xmm13, %ymm13
vdivpd	%ymm6, %ymm4, %ymm4
vdivpd	%ymm6, %ymm12, %ymm12
vdivpd	%ymm6, %ymm31, %ymm31
vdivpd	%ymm6, %ymm13, %ymm13
vmulpd	%ymm7, %ymm4, %ymm4
vmulpd	%ymm7, %ymm12, %ymm12
vmulpd	%ymm7, %ymm31, %ymm31
vmulpd	%ymm7, %ymm13, %ymm13
vaddpd	%ymm4, %ymm8, %ymm4
vaddpd	%ymm8, %ymm12, %ymm12
vaddpd	%ymm8, %ymm31, %ymm31
vaddpd	%ymm8, %ymm13, %ymm13
vmovupd	%ymm4, -352(%rbx,%rax,8)
vmovupd	%ymm12, -320(%rbx,%rax,8)
vmovupd	%ymm31, -288(%rbx,%rax,8)
vmovupd	%ymm13, -256(%rbx,%rax,8)
vmovupd	%ymm1, -224(%r15,%rax,8)
vmovupd	%ymm1, -192(%r15,%rax,8)
vmovupd	%ymm1, -160(%r15,%rax,8)
vmovupd	%ymm1, -128(%r15,%rax,8)
vmovupd	%ymm1, -224(%r12,%rax,8)
vmovupd	%ymm1, -192(%r12,%rax,8)
vmovupd	%ymm1, -160(%r12,%rax,8)
vmovupd	%ymm1, -128(%r12,%rax,8)
vpaddd	LCPI0_59(%rip){1to4}, %xmm11, %xmm4
vpaddd	LCPI0_60(%rip){1to4}, %xmm11, %xmm12
vpaddd	LCPI0_61(%rip){1to4}, %xmm11, %xmm13
vpaddd	%xmm5, %xmm11, %xmm31
vcvtdq2pd	%xmm4, %ymm4
vcvtdq2pd	%xmm12, %ymm12
vcvtdq2pd	%xmm13, %ymm13
vcvtdq2pd	%xmm31, %ymm31
vdivpd	%ymm6, %ymm4, %ymm4
vdivpd	%ymm6, %ymm12, %ymm12
vdivpd	%ymm6, %ymm13, %ymm13
vdivpd	%ymm6, %ymm31, %ymm31
vmulpd	%ymm7, %ymm4, %ymm4
vmulpd	%ymm7, %ymm12, %ymm12
vmulpd	%ymm7, %ymm13, %ymm13
vmulpd	%ymm7, %ymm31, %ymm31
vaddpd	%ymm4, %ymm8, %ymm4
vaddpd	%ymm8, %ymm12, %ymm12
vaddpd	%ymm8, %ymm13, %ymm13
vaddpd	%ymm8, %ymm31, %ymm31
vmovupd	%ymm4, -224(%rbx,%rax,8)
vmovupd	%ymm12, -192(%rbx,%rax,8)
vmovupd	%ymm13, -160(%rbx,%rax,8)
vmovupd	%ymm31, -128(%rbx,%rax,8)
vmovupd	%ymm1, -96(%r15,%rax,8)
vmovupd	%ymm1, -64(%r15,%rax,8)
vmovupd	%ymm1, -32(%r15,%rax,8)
vmovupd	%ymm1, (%r15,%rax,8)
vmovupd	%ymm1, -96(%r12,%rax,8)
vmovupd	%ymm1, -64(%r12,%rax,8)
vmovupd	%ymm1, -32(%r12,%rax,8)
vmovupd	%ymm1, (%r12,%rax,8)
vpaddd	%xmm2, %xmm11, %xmm4
vpaddd	%xmm9, %xmm11, %xmm12
vpaddd	%xmm3, %xmm11, %xmm13
vpaddd	%xmm10, %xmm11, %xmm11
vcvtdq2pd	%xmm4, %ymm4
vcvtdq2pd	%xmm12, %ymm12
vcvtdq2pd	%xmm13, %ymm13
vcvtdq2pd	%xmm11, %ymm11
vdivpd	%ymm6, %ymm4, %ymm4
vdivpd	%ymm6, %ymm12, %ymm12
vdivpd	%ymm6, %ymm13, %ymm13
vdivpd	%ymm6, %ymm11, %ymm11
vmulpd	%ymm7, %ymm4, %ymm4
vmulpd	%ymm7, %ymm12, %ymm12
vmulpd	%ymm7, %ymm13, %ymm13
vmulpd	%ymm7, %ymm11, %ymm11
vaddpd	%ymm4, %ymm8, %ymm4
vaddpd	%ymm8, %ymm12, %ymm12
vaddpd	%ymm8, %ymm13, %ymm13
vaddpd	%ymm8, %ymm11, %ymm11
vmovupd	%ymm4, -96(%rbx,%rax,8)
vmovupd	%ymm12, -64(%rbx,%rax,8)
vmovupd	%ymm13, -32(%rbx,%rax,8)
vmovupd	%ymm11, (%rbx,%rax,8)
vpaddq	%ymm30, %ymm0, %ymm0
addq	$256, %rax
jmp	LBB0_2
