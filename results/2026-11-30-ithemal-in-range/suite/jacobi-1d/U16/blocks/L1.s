vmovupd	(%rbx,%rdx,8), %ymm2
vmovupd	32(%rbx,%rdx,8), %ymm3
vmovupd	64(%rbx,%rdx,8), %ymm4
vmovupd	96(%rbx,%rdx,8), %ymm5
vaddpd	8(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	40(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	72(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	104(%rbx,%rdx,8), %ymm5, %ymm5
vaddpd	16(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	48(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	80(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	112(%rbx,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 8(%r14,%rdx,8)
vmovupd	%ymm3, 40(%r14,%rdx,8)
vmovupd	%ymm4, 72(%r14,%rdx,8)
vmovupd	%ymm5, 104(%r14,%rdx,8)
vmovupd	128(%rbx,%rdx,8), %ymm2
vmovupd	160(%rbx,%rdx,8), %ymm3
vmovupd	192(%rbx,%rdx,8), %ymm4
vmovupd	224(%rbx,%rdx,8), %ymm5
vaddpd	136(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	168(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	200(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	232(%rbx,%rdx,8), %ymm5, %ymm5
vaddpd	144(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	176(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	208(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	240(%rbx,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 136(%r14,%rdx,8)
vmovupd	%ymm3, 168(%r14,%rdx,8)
vmovupd	%ymm4, 200(%r14,%rdx,8)
vmovupd	%ymm5, 232(%r14,%rdx,8)
vmovupd	256(%rbx,%rdx,8), %ymm2
vmovupd	288(%rbx,%rdx,8), %ymm3
vmovupd	320(%rbx,%rdx,8), %ymm4
vmovupd	352(%rbx,%rdx,8), %ymm5
vaddpd	264(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	296(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	328(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	360(%rbx,%rdx,8), %ymm5, %ymm5
vaddpd	272(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	304(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	336(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	368(%rbx,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 264(%r14,%rdx,8)
vmovupd	%ymm3, 296(%r14,%rdx,8)
vmovupd	%ymm4, 328(%r14,%rdx,8)
vmovupd	%ymm5, 360(%r14,%rdx,8)
vmovupd	384(%rbx,%rdx,8), %ymm2
vmovupd	416(%rbx,%rdx,8), %ymm3
vmovupd	448(%rbx,%rdx,8), %ymm4
vmovupd	480(%rbx,%rdx,8), %ymm5
vaddpd	392(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	424(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	456(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	488(%rbx,%rdx,8), %ymm5, %ymm5
vaddpd	400(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	432(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	464(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	496(%rbx,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 392(%r14,%rdx,8)
vmovupd	%ymm3, 424(%r14,%rdx,8)
vmovupd	%ymm4, 456(%r14,%rdx,8)
vmovupd	%ymm5, 488(%r14,%rdx,8)
vmovupd	512(%rbx,%rdx,8), %ymm2
vmovupd	544(%rbx,%rdx,8), %ymm3
vmovupd	576(%rbx,%rdx,8), %ymm4
vmovupd	608(%rbx,%rdx,8), %ymm5
vaddpd	520(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	552(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	584(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	616(%rbx,%rdx,8), %ymm5, %ymm5
vaddpd	528(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	560(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	592(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	624(%rbx,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 520(%r14,%rdx,8)
vmovupd	%ymm3, 552(%r14,%rdx,8)
vmovupd	%ymm4, 584(%r14,%rdx,8)
vmovupd	%ymm5, 616(%r14,%rdx,8)
vmovupd	640(%rbx,%rdx,8), %ymm2
vmovupd	672(%rbx,%rdx,8), %ymm3
vmovupd	704(%rbx,%rdx,8), %ymm4
vmovupd	736(%rbx,%rdx,8), %ymm5
vaddpd	648(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	680(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	712(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	744(%rbx,%rdx,8), %ymm5, %ymm5
vaddpd	656(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	688(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	720(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	752(%rbx,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 648(%r14,%rdx,8)
vmovupd	%ymm3, 680(%r14,%rdx,8)
vmovupd	%ymm4, 712(%r14,%rdx,8)
vmovupd	%ymm5, 744(%r14,%rdx,8)
vmovupd	768(%rbx,%rdx,8), %ymm2
vmovupd	800(%rbx,%rdx,8), %ymm3
vmovupd	832(%rbx,%rdx,8), %ymm4
vmovupd	864(%rbx,%rdx,8), %ymm5
vaddpd	776(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	808(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	840(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	872(%rbx,%rdx,8), %ymm5, %ymm5
vaddpd	784(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	816(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	848(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	880(%rbx,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 776(%r14,%rdx,8)
vmovupd	%ymm3, 808(%r14,%rdx,8)
vmovupd	%ymm4, 840(%r14,%rdx,8)
vmovupd	%ymm5, 872(%r14,%rdx,8)
vmovupd	896(%rbx,%rdx,8), %ymm2
vmovupd	928(%rbx,%rdx,8), %ymm3
vmovupd	960(%rbx,%rdx,8), %ymm4
vmovupd	992(%rbx,%rdx,8), %ymm5
vaddpd	904(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	936(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	968(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	1000(%rbx,%rdx,8), %ymm5, %ymm5
vaddpd	912(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	944(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	976(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	1008(%rbx,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 904(%r14,%rdx,8)
vmovupd	%ymm3, 936(%r14,%rdx,8)
vmovupd	%ymm4, 968(%r14,%rdx,8)
vmovupd	%ymm5, 1000(%r14,%rdx,8)
vmovupd	1024(%rbx,%rdx,8), %ymm2
vmovupd	1056(%rbx,%rdx,8), %ymm3
vmovupd	1088(%rbx,%rdx,8), %ymm4
vmovupd	1120(%rbx,%rdx,8), %ymm5
vaddpd	1032(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	1064(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	1096(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	1128(%rbx,%rdx,8), %ymm5, %ymm5
vaddpd	1040(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	1072(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	1104(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	1136(%rbx,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 1032(%r14,%rdx,8)
vmovupd	%ymm3, 1064(%r14,%rdx,8)
vmovupd	%ymm4, 1096(%r14,%rdx,8)
vmovupd	%ymm5, 1128(%r14,%rdx,8)
vmovupd	1152(%rbx,%rdx,8), %ymm2
vmovupd	1184(%rbx,%rdx,8), %ymm3
vmovupd	1216(%rbx,%rdx,8), %ymm4
vmovupd	1248(%rbx,%rdx,8), %ymm5
vaddpd	1160(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	1192(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	1224(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	1256(%rbx,%rdx,8), %ymm5, %ymm5
vaddpd	1168(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	1200(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	1232(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	1264(%rbx,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 1160(%r14,%rdx,8)
vmovupd	%ymm3, 1192(%r14,%rdx,8)
vmovupd	%ymm4, 1224(%r14,%rdx,8)
vmovupd	%ymm5, 1256(%r14,%rdx,8)
vmovupd	1280(%rbx,%rdx,8), %ymm2
vmovupd	1312(%rbx,%rdx,8), %ymm3
vmovupd	1344(%rbx,%rdx,8), %ymm4
vmovupd	1376(%rbx,%rdx,8), %ymm5
vaddpd	1288(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	1320(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	1352(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	1384(%rbx,%rdx,8), %ymm5, %ymm5
vaddpd	1296(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	1328(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	1360(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	1392(%rbx,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 1288(%r14,%rdx,8)
vmovupd	%ymm3, 1320(%r14,%rdx,8)
vmovupd	%ymm4, 1352(%r14,%rdx,8)
vmovupd	%ymm5, 1384(%r14,%rdx,8)
vmovupd	1408(%rbx,%rdx,8), %ymm2
vmovupd	1440(%rbx,%rdx,8), %ymm3
vmovupd	1472(%rbx,%rdx,8), %ymm4
vmovupd	1504(%rbx,%rdx,8), %ymm5
vaddpd	1416(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	1448(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	1480(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	1512(%rbx,%rdx,8), %ymm5, %ymm5
vaddpd	1424(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	1456(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	1488(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	1520(%rbx,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmovupd	%ymm2, 1416(%r14,%rdx,8)
vmovupd	%ymm3, 1448(%r14,%rdx,8)
vmulpd	%ymm0, %ymm5, %ymm2
vmovupd	%ymm4, 1480(%r14,%rdx,8)
vmovupd	%ymm2, 1512(%r14,%rdx,8)
cmpq	$1792, %rdx
je	LBB0_11
vmovupd	1536(%rbx,%rdx,8), %ymm2
vmovupd	1568(%rbx,%rdx,8), %ymm3
vmovupd	1600(%rbx,%rdx,8), %ymm4
vmovupd	1632(%rbx,%rdx,8), %ymm5
vaddpd	1544(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	1576(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	1608(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	1640(%rbx,%rdx,8), %ymm5, %ymm5
vaddpd	1552(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	1584(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	1616(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	1648(%rbx,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 1544(%r14,%rdx,8)
vmovupd	%ymm3, 1576(%r14,%rdx,8)
vmovupd	%ymm4, 1608(%r14,%rdx,8)
vmovupd	%ymm5, 1640(%r14,%rdx,8)
vmovupd	1664(%rbx,%rdx,8), %ymm2
vmovupd	1696(%rbx,%rdx,8), %ymm3
vmovupd	1728(%rbx,%rdx,8), %ymm4
vmovupd	1760(%rbx,%rdx,8), %ymm5
vaddpd	1672(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	1704(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	1736(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	1768(%rbx,%rdx,8), %ymm5, %ymm5
vaddpd	1680(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	1712(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	1744(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	1776(%rbx,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 1672(%r14,%rdx,8)
vmovupd	%ymm3, 1704(%r14,%rdx,8)
vmovupd	%ymm4, 1736(%r14,%rdx,8)
vmovupd	%ymm5, 1768(%r14,%rdx,8)
vmovupd	1792(%rbx,%rdx,8), %ymm2
vmovupd	1824(%rbx,%rdx,8), %ymm3
vmovupd	1856(%rbx,%rdx,8), %ymm4
vmovupd	1888(%rbx,%rdx,8), %ymm5
vaddpd	1800(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	1832(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	1864(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	1896(%rbx,%rdx,8), %ymm5, %ymm5
vaddpd	1808(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	1840(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	1872(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	1904(%rbx,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 1800(%r14,%rdx,8)
vmovupd	%ymm3, 1832(%r14,%rdx,8)
vmovupd	%ymm4, 1864(%r14,%rdx,8)
vmovupd	%ymm5, 1896(%r14,%rdx,8)
vmovupd	1920(%rbx,%rdx,8), %ymm2
vmovupd	1952(%rbx,%rdx,8), %ymm3
vmovupd	1984(%rbx,%rdx,8), %ymm4
vmovupd	2016(%rbx,%rdx,8), %ymm5
vaddpd	1928(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	1960(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	1992(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	2024(%rbx,%rdx,8), %ymm5, %ymm5
vaddpd	1936(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	1968(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	2000(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	2032(%rbx,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmovupd	%ymm2, 1928(%r14,%rdx,8)
vmovupd	%ymm3, 1960(%r14,%rdx,8)
vmulpd	%ymm0, %ymm5, %ymm2
vmovupd	%ymm4, 1992(%r14,%rdx,8)
vmovupd	%ymm2, 2024(%r14,%rdx,8)
addq	$256, %rdx
jmp	LBB0_9
