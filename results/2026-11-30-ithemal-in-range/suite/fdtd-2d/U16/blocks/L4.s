vmovupd	8(%rdi,%rax,8), %ymm4
vmovupd	40(%rdi,%rax,8), %ymm5
vmovupd	72(%rdi,%rax,8), %ymm6
vmovupd	104(%rdi,%rax,8), %ymm7
vsubpd	(%rdi,%rax,8), %ymm4, %ymm4
vsubpd	32(%rdi,%rax,8), %ymm5, %ymm5
vsubpd	64(%rdi,%rax,8), %ymm6, %ymm6
vsubpd	96(%rdi,%rax,8), %ymm7, %ymm7
vfmadd213pd	8(%r10,%rax,8), %ymm1, %ymm4
vfmadd213pd	40(%r10,%rax,8), %ymm1, %ymm5
vfmadd213pd	72(%r10,%rax,8), %ymm1, %ymm6
vfmadd213pd	104(%r10,%rax,8), %ymm1, %ymm7
vmovupd	%ymm4, 8(%r10,%rax,8)
vmovupd	%ymm5, 40(%r10,%rax,8)
vmovupd	%ymm6, 72(%r10,%rax,8)
vmovupd	%ymm7, 104(%r10,%rax,8)
vmovupd	136(%rdi,%rax,8), %ymm4
vmovupd	168(%rdi,%rax,8), %ymm5
vmovupd	200(%rdi,%rax,8), %ymm6
vmovupd	232(%rdi,%rax,8), %ymm7
vsubpd	128(%rdi,%rax,8), %ymm4, %ymm4
vsubpd	160(%rdi,%rax,8), %ymm5, %ymm5
vsubpd	192(%rdi,%rax,8), %ymm6, %ymm6
vsubpd	224(%rdi,%rax,8), %ymm7, %ymm7
vfmadd213pd	136(%r10,%rax,8), %ymm1, %ymm4
vfmadd213pd	168(%r10,%rax,8), %ymm1, %ymm5
vfmadd213pd	200(%r10,%rax,8), %ymm1, %ymm6
vfmadd213pd	232(%r10,%rax,8), %ymm1, %ymm7
vmovupd	%ymm4, 136(%r10,%rax,8)
vmovupd	%ymm5, 168(%r10,%rax,8)
vmovupd	%ymm6, 200(%r10,%rax,8)
vmovupd	%ymm7, 232(%r10,%rax,8)
vmovupd	264(%rdi,%rax,8), %ymm4
vmovupd	296(%rdi,%rax,8), %ymm5
vmovupd	328(%rdi,%rax,8), %ymm6
vmovupd	360(%rdi,%rax,8), %ymm7
vsubpd	256(%rdi,%rax,8), %ymm4, %ymm4
vsubpd	288(%rdi,%rax,8), %ymm5, %ymm5
vsubpd	320(%rdi,%rax,8), %ymm6, %ymm6
vsubpd	352(%rdi,%rax,8), %ymm7, %ymm7
vfmadd213pd	264(%r10,%rax,8), %ymm1, %ymm4
vfmadd213pd	296(%r10,%rax,8), %ymm1, %ymm5
vfmadd213pd	328(%r10,%rax,8), %ymm1, %ymm6
vfmadd213pd	360(%r10,%rax,8), %ymm1, %ymm7
vmovupd	%ymm4, 264(%r10,%rax,8)
vmovupd	%ymm5, 296(%r10,%rax,8)
vmovupd	%ymm6, 328(%r10,%rax,8)
vmovupd	%ymm7, 360(%r10,%rax,8)
vmovupd	392(%rdi,%rax,8), %ymm4
vmovupd	424(%rdi,%rax,8), %ymm5
vmovupd	456(%rdi,%rax,8), %ymm6
vmovupd	488(%rdi,%rax,8), %ymm7
vsubpd	384(%rdi,%rax,8), %ymm4, %ymm4
vsubpd	416(%rdi,%rax,8), %ymm5, %ymm5
vsubpd	448(%rdi,%rax,8), %ymm6, %ymm6
vsubpd	480(%rdi,%rax,8), %ymm7, %ymm7
vfmadd213pd	392(%r10,%rax,8), %ymm1, %ymm4
vfmadd213pd	424(%r10,%rax,8), %ymm1, %ymm5
vfmadd213pd	456(%r10,%rax,8), %ymm1, %ymm6
vfmadd213pd	488(%r10,%rax,8), %ymm1, %ymm7
vmovupd	%ymm4, 392(%r10,%rax,8)
vmovupd	%ymm5, 424(%r10,%rax,8)
vmovupd	%ymm6, 456(%r10,%rax,8)
vmovupd	%ymm7, 488(%r10,%rax,8)
vmovupd	520(%rdi,%rax,8), %ymm4
vmovupd	552(%rdi,%rax,8), %ymm5
vmovupd	584(%rdi,%rax,8), %ymm6
vmovupd	616(%rdi,%rax,8), %ymm7
vsubpd	512(%rdi,%rax,8), %ymm4, %ymm4
vsubpd	544(%rdi,%rax,8), %ymm5, %ymm5
vsubpd	576(%rdi,%rax,8), %ymm6, %ymm6
vsubpd	608(%rdi,%rax,8), %ymm7, %ymm7
vfmadd213pd	520(%r10,%rax,8), %ymm1, %ymm4
vfmadd213pd	552(%r10,%rax,8), %ymm1, %ymm5
vfmadd213pd	584(%r10,%rax,8), %ymm1, %ymm6
vfmadd213pd	616(%r10,%rax,8), %ymm1, %ymm7
vmovupd	%ymm4, 520(%r10,%rax,8)
vmovupd	%ymm5, 552(%r10,%rax,8)
vmovupd	%ymm6, 584(%r10,%rax,8)
vmovupd	%ymm7, 616(%r10,%rax,8)
vmovupd	648(%rdi,%rax,8), %ymm4
vmovupd	680(%rdi,%rax,8), %ymm5
vmovupd	712(%rdi,%rax,8), %ymm6
vmovupd	744(%rdi,%rax,8), %ymm7
vsubpd	640(%rdi,%rax,8), %ymm4, %ymm4
vsubpd	672(%rdi,%rax,8), %ymm5, %ymm5
vsubpd	704(%rdi,%rax,8), %ymm6, %ymm6
vsubpd	736(%rdi,%rax,8), %ymm7, %ymm7
vfmadd213pd	648(%r10,%rax,8), %ymm1, %ymm4
vfmadd213pd	680(%r10,%rax,8), %ymm1, %ymm5
vfmadd213pd	712(%r10,%rax,8), %ymm1, %ymm6
vfmadd213pd	744(%r10,%rax,8), %ymm1, %ymm7
vmovupd	%ymm4, 648(%r10,%rax,8)
vmovupd	%ymm5, 680(%r10,%rax,8)
vmovupd	%ymm6, 712(%r10,%rax,8)
vmovupd	%ymm7, 744(%r10,%rax,8)
vmovupd	776(%rdi,%rax,8), %ymm4
vmovupd	808(%rdi,%rax,8), %ymm5
vmovupd	840(%rdi,%rax,8), %ymm6
vmovupd	872(%rdi,%rax,8), %ymm7
vsubpd	768(%rdi,%rax,8), %ymm4, %ymm4
vsubpd	800(%rdi,%rax,8), %ymm5, %ymm5
vsubpd	832(%rdi,%rax,8), %ymm6, %ymm6
vsubpd	864(%rdi,%rax,8), %ymm7, %ymm7
vfmadd213pd	776(%r10,%rax,8), %ymm1, %ymm4
vfmadd213pd	808(%r10,%rax,8), %ymm1, %ymm5
vfmadd213pd	840(%r10,%rax,8), %ymm1, %ymm6
vfmadd213pd	872(%r10,%rax,8), %ymm1, %ymm7
vmovupd	%ymm4, 776(%r10,%rax,8)
vmovupd	%ymm5, 808(%r10,%rax,8)
vmovupd	%ymm6, 840(%r10,%rax,8)
vmovupd	%ymm7, 872(%r10,%rax,8)
vmovupd	904(%rdi,%rax,8), %ymm4
vmovupd	936(%rdi,%rax,8), %ymm5
vmovupd	968(%rdi,%rax,8), %ymm6
vmovupd	1000(%rdi,%rax,8), %ymm7
vsubpd	896(%rdi,%rax,8), %ymm4, %ymm4
vsubpd	928(%rdi,%rax,8), %ymm5, %ymm5
vsubpd	960(%rdi,%rax,8), %ymm6, %ymm6
vsubpd	992(%rdi,%rax,8), %ymm7, %ymm7
vfmadd213pd	904(%r10,%rax,8), %ymm1, %ymm4
vfmadd213pd	936(%r10,%rax,8), %ymm1, %ymm5
vfmadd213pd	968(%r10,%rax,8), %ymm1, %ymm6
vfmadd213pd	1000(%r10,%rax,8), %ymm1, %ymm7
vmovupd	%ymm4, 904(%r10,%rax,8)
vmovupd	%ymm5, 936(%r10,%rax,8)
vmovupd	%ymm6, 968(%r10,%rax,8)
vmovupd	%ymm7, 1000(%r10,%rax,8)
vmovupd	1032(%rdi,%rax,8), %ymm4
vmovupd	1064(%rdi,%rax,8), %ymm5
vmovupd	1096(%rdi,%rax,8), %ymm6
vmovupd	1128(%rdi,%rax,8), %ymm7
vsubpd	1024(%rdi,%rax,8), %ymm4, %ymm4
vsubpd	1056(%rdi,%rax,8), %ymm5, %ymm5
vsubpd	1088(%rdi,%rax,8), %ymm6, %ymm6
vsubpd	1120(%rdi,%rax,8), %ymm7, %ymm7
vfmadd213pd	1032(%r10,%rax,8), %ymm1, %ymm4
vfmadd213pd	1064(%r10,%rax,8), %ymm1, %ymm5
vfmadd213pd	1096(%r10,%rax,8), %ymm1, %ymm6
vfmadd213pd	1128(%r10,%rax,8), %ymm1, %ymm7
vmovupd	%ymm4, 1032(%r10,%rax,8)
vmovupd	%ymm5, 1064(%r10,%rax,8)
vmovupd	%ymm6, 1096(%r10,%rax,8)
vmovupd	%ymm7, 1128(%r10,%rax,8)
vmovupd	1160(%rdi,%rax,8), %ymm4
vmovupd	1192(%rdi,%rax,8), %ymm5
vmovupd	1224(%rdi,%rax,8), %ymm6
vmovupd	1256(%rdi,%rax,8), %ymm7
vsubpd	1152(%rdi,%rax,8), %ymm4, %ymm4
vsubpd	1184(%rdi,%rax,8), %ymm5, %ymm5
vsubpd	1216(%rdi,%rax,8), %ymm6, %ymm6
vsubpd	1248(%rdi,%rax,8), %ymm7, %ymm7
vfmadd213pd	1160(%r10,%rax,8), %ymm1, %ymm4
vfmadd213pd	1192(%r10,%rax,8), %ymm1, %ymm5
vfmadd213pd	1224(%r10,%rax,8), %ymm1, %ymm6
vfmadd213pd	1256(%r10,%rax,8), %ymm1, %ymm7
vmovupd	%ymm4, 1160(%r10,%rax,8)
vmovupd	%ymm5, 1192(%r10,%rax,8)
vmovupd	%ymm6, 1224(%r10,%rax,8)
vmovupd	%ymm7, 1256(%r10,%rax,8)
cmpq	$1024, %rax
je	LBB0_28
vmovupd	1288(%rdi,%rax,8), %ymm4
vmovupd	1320(%rdi,%rax,8), %ymm5
vmovupd	1352(%rdi,%rax,8), %ymm6
vmovupd	1384(%rdi,%rax,8), %ymm7
vsubpd	1280(%rdi,%rax,8), %ymm4, %ymm4
vsubpd	1312(%rdi,%rax,8), %ymm5, %ymm5
vsubpd	1344(%rdi,%rax,8), %ymm6, %ymm6
vsubpd	1376(%rdi,%rax,8), %ymm7, %ymm7
vfmadd213pd	1288(%r10,%rax,8), %ymm1, %ymm4
vfmadd213pd	1320(%r10,%rax,8), %ymm1, %ymm5
vfmadd213pd	1352(%r10,%rax,8), %ymm1, %ymm6
vfmadd213pd	1384(%r10,%rax,8), %ymm1, %ymm7
vmovupd	%ymm4, 1288(%r10,%rax,8)
vmovupd	%ymm5, 1320(%r10,%rax,8)
vmovupd	%ymm6, 1352(%r10,%rax,8)
vmovupd	%ymm7, 1384(%r10,%rax,8)
vmovupd	1416(%rdi,%rax,8), %ymm4
vmovupd	1448(%rdi,%rax,8), %ymm5
vmovupd	1480(%rdi,%rax,8), %ymm6
vmovupd	1512(%rdi,%rax,8), %ymm7
vsubpd	1408(%rdi,%rax,8), %ymm4, %ymm4
vsubpd	1440(%rdi,%rax,8), %ymm5, %ymm5
vsubpd	1472(%rdi,%rax,8), %ymm6, %ymm6
vsubpd	1504(%rdi,%rax,8), %ymm7, %ymm7
vfmadd213pd	1416(%r10,%rax,8), %ymm1, %ymm4
vfmadd213pd	1448(%r10,%rax,8), %ymm1, %ymm5
vfmadd213pd	1480(%r10,%rax,8), %ymm1, %ymm6
vfmadd213pd	1512(%r10,%rax,8), %ymm1, %ymm7
vmovupd	%ymm4, 1416(%r10,%rax,8)
vmovupd	%ymm5, 1448(%r10,%rax,8)
vmovupd	%ymm6, 1480(%r10,%rax,8)
vmovupd	%ymm7, 1512(%r10,%rax,8)
vmovupd	1544(%rdi,%rax,8), %ymm4
vmovupd	1576(%rdi,%rax,8), %ymm5
vmovupd	1608(%rdi,%rax,8), %ymm6
vmovupd	1640(%rdi,%rax,8), %ymm7
vsubpd	1536(%rdi,%rax,8), %ymm4, %ymm4
vsubpd	1568(%rdi,%rax,8), %ymm5, %ymm5
vsubpd	1600(%rdi,%rax,8), %ymm6, %ymm6
vsubpd	1632(%rdi,%rax,8), %ymm7, %ymm7
vfmadd213pd	1544(%r10,%rax,8), %ymm1, %ymm4
vfmadd213pd	1576(%r10,%rax,8), %ymm1, %ymm5
vfmadd213pd	1608(%r10,%rax,8), %ymm1, %ymm6
vfmadd213pd	1640(%r10,%rax,8), %ymm1, %ymm7
vmovupd	%ymm4, 1544(%r10,%rax,8)
vmovupd	%ymm5, 1576(%r10,%rax,8)
vmovupd	%ymm6, 1608(%r10,%rax,8)
vmovupd	%ymm7, 1640(%r10,%rax,8)
vmovupd	1672(%rdi,%rax,8), %ymm4
vmovupd	1704(%rdi,%rax,8), %ymm5
vmovupd	1736(%rdi,%rax,8), %ymm6
vmovupd	1768(%rdi,%rax,8), %ymm7
vsubpd	1664(%rdi,%rax,8), %ymm4, %ymm4
vsubpd	1696(%rdi,%rax,8), %ymm5, %ymm5
vsubpd	1728(%rdi,%rax,8), %ymm6, %ymm6
vsubpd	1760(%rdi,%rax,8), %ymm7, %ymm7
vfmadd213pd	1672(%r10,%rax,8), %ymm1, %ymm4
vfmadd213pd	1704(%r10,%rax,8), %ymm1, %ymm5
vfmadd213pd	1736(%r10,%rax,8), %ymm1, %ymm6
vfmadd213pd	1768(%r10,%rax,8), %ymm1, %ymm7
vmovupd	%ymm4, 1672(%r10,%rax,8)
vmovupd	%ymm5, 1704(%r10,%rax,8)
vmovupd	%ymm6, 1736(%r10,%rax,8)
vmovupd	%ymm7, 1768(%r10,%rax,8)
vmovupd	1800(%rdi,%rax,8), %ymm4
vmovupd	1832(%rdi,%rax,8), %ymm5
vmovupd	1864(%rdi,%rax,8), %ymm6
vmovupd	1896(%rdi,%rax,8), %ymm7
vsubpd	1792(%rdi,%rax,8), %ymm4, %ymm4
vsubpd	1824(%rdi,%rax,8), %ymm5, %ymm5
vsubpd	1856(%rdi,%rax,8), %ymm6, %ymm6
vsubpd	1888(%rdi,%rax,8), %ymm7, %ymm7
vfmadd213pd	1800(%r10,%rax,8), %ymm1, %ymm4
vfmadd213pd	1832(%r10,%rax,8), %ymm1, %ymm5
vfmadd213pd	1864(%r10,%rax,8), %ymm1, %ymm6
vfmadd213pd	1896(%r10,%rax,8), %ymm1, %ymm7
vmovupd	%ymm4, 1800(%r10,%rax,8)
vmovupd	%ymm5, 1832(%r10,%rax,8)
vmovupd	%ymm6, 1864(%r10,%rax,8)
vmovupd	%ymm7, 1896(%r10,%rax,8)
vmovupd	1928(%rdi,%rax,8), %ymm4
vmovupd	1960(%rdi,%rax,8), %ymm5
vmovupd	1992(%rdi,%rax,8), %ymm6
vmovupd	2024(%rdi,%rax,8), %ymm7
vsubpd	1920(%rdi,%rax,8), %ymm4, %ymm4
vsubpd	1952(%rdi,%rax,8), %ymm5, %ymm5
vsubpd	1984(%rdi,%rax,8), %ymm6, %ymm6
vsubpd	2016(%rdi,%rax,8), %ymm7, %ymm7
vfmadd213pd	1928(%r10,%rax,8), %ymm1, %ymm4
vfmadd213pd	1960(%r10,%rax,8), %ymm1, %ymm5
vfmadd213pd	1992(%r10,%rax,8), %ymm1, %ymm6
vfmadd213pd	2024(%r10,%rax,8), %ymm1, %ymm7
vmovupd	%ymm4, 1928(%r10,%rax,8)
vmovupd	%ymm5, 1960(%r10,%rax,8)
vmovupd	%ymm6, 1992(%r10,%rax,8)
vmovupd	%ymm7, 2024(%r10,%rax,8)
addq	$256, %rax
jmp	LBB0_26
