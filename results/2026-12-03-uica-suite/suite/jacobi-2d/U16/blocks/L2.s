vmovupd	8(%r11,%r14,8), %ymm3
vmovupd	40(%r11,%r14,8), %ymm4
vmovupd	72(%r11,%r14,8), %ymm5
vmovupd	104(%r11,%r14,8), %ymm6
vaddpd	(%r11,%r14,8), %ymm3, %ymm3
vaddpd	32(%r11,%r14,8), %ymm4, %ymm4
vaddpd	64(%r11,%r14,8), %ymm5, %ymm5
vaddpd	96(%r11,%r14,8), %ymm6, %ymm6
vaddpd	16(%r11,%r14,8), %ymm3, %ymm3
vaddpd	48(%r11,%r14,8), %ymm4, %ymm4
vaddpd	80(%r11,%r14,8), %ymm5, %ymm5
vaddpd	112(%r11,%r14,8), %ymm6, %ymm6
vaddpd	10408(%r11,%r14,8), %ymm3, %ymm3
vaddpd	10440(%r11,%r14,8), %ymm4, %ymm4
vaddpd	10472(%r11,%r14,8), %ymm5, %ymm5
vaddpd	10504(%r11,%r14,8), %ymm6, %ymm6
vaddpd	-10392(%r11,%r14,8), %ymm3, %ymm3
vaddpd	-10360(%r11,%r14,8), %ymm4, %ymm4
vaddpd	-10328(%r11,%r14,8), %ymm5, %ymm5
vaddpd	-10296(%r11,%r14,8), %ymm6, %ymm6
vmulpd	%ymm1, %ymm3, %ymm3
vmulpd	%ymm1, %ymm4, %ymm4
vmulpd	%ymm1, %ymm5, %ymm5
vmovupd	%ymm3, 8(%r10,%r14,8)
vmovupd	%ymm4, 40(%r10,%r14,8)
vmulpd	%ymm1, %ymm6, %ymm3
vmovupd	%ymm5, 72(%r10,%r14,8)
vmovupd	%ymm3, 104(%r10,%r14,8)
cmpq	$1280, %r14
je	LBB0_23
vmovupd	136(%r11,%r14,8), %ymm3
vmovupd	168(%r11,%r14,8), %ymm4
vmovupd	200(%r11,%r14,8), %ymm5
vmovupd	232(%r11,%r14,8), %ymm6
vaddpd	128(%r11,%r14,8), %ymm3, %ymm3
vaddpd	160(%r11,%r14,8), %ymm4, %ymm4
vaddpd	192(%r11,%r14,8), %ymm5, %ymm5
vaddpd	224(%r11,%r14,8), %ymm6, %ymm6
vaddpd	144(%r11,%r14,8), %ymm3, %ymm3
vaddpd	176(%r11,%r14,8), %ymm4, %ymm4
vaddpd	208(%r11,%r14,8), %ymm5, %ymm5
vaddpd	240(%r11,%r14,8), %ymm6, %ymm6
vaddpd	10536(%r11,%r14,8), %ymm3, %ymm3
vaddpd	10568(%r11,%r14,8), %ymm4, %ymm4
vaddpd	10600(%r11,%r14,8), %ymm5, %ymm5
vaddpd	10632(%r11,%r14,8), %ymm6, %ymm6
vaddpd	-10264(%r11,%r14,8), %ymm3, %ymm3
vaddpd	-10232(%r11,%r14,8), %ymm4, %ymm4
vaddpd	-10200(%r11,%r14,8), %ymm5, %ymm5
vaddpd	-10168(%r11,%r14,8), %ymm6, %ymm6
vmulpd	%ymm1, %ymm3, %ymm3
vmulpd	%ymm1, %ymm4, %ymm4
vmulpd	%ymm1, %ymm5, %ymm5
vmulpd	%ymm1, %ymm6, %ymm6
vmovupd	%ymm3, 136(%r10,%r14,8)
vmovupd	%ymm4, 168(%r10,%r14,8)
vmovupd	%ymm5, 200(%r10,%r14,8)
vmovupd	%ymm6, 232(%r10,%r14,8)
vmovupd	264(%r11,%r14,8), %ymm3
vmovupd	296(%r11,%r14,8), %ymm4
vmovupd	328(%r11,%r14,8), %ymm5
vmovupd	360(%r11,%r14,8), %ymm6
vaddpd	256(%r11,%r14,8), %ymm3, %ymm3
vaddpd	288(%r11,%r14,8), %ymm4, %ymm4
vaddpd	320(%r11,%r14,8), %ymm5, %ymm5
vaddpd	352(%r11,%r14,8), %ymm6, %ymm6
vaddpd	272(%r11,%r14,8), %ymm3, %ymm3
vaddpd	304(%r11,%r14,8), %ymm4, %ymm4
vaddpd	336(%r11,%r14,8), %ymm5, %ymm5
vaddpd	368(%r11,%r14,8), %ymm6, %ymm6
vaddpd	10664(%r11,%r14,8), %ymm3, %ymm3
vaddpd	10696(%r11,%r14,8), %ymm4, %ymm4
vaddpd	10728(%r11,%r14,8), %ymm5, %ymm5
vaddpd	10760(%r11,%r14,8), %ymm6, %ymm6
vaddpd	-10136(%r11,%r14,8), %ymm3, %ymm3
vaddpd	-10104(%r11,%r14,8), %ymm4, %ymm4
vaddpd	-10072(%r11,%r14,8), %ymm5, %ymm5
vaddpd	-10040(%r11,%r14,8), %ymm6, %ymm6
vmulpd	%ymm1, %ymm3, %ymm3
vmulpd	%ymm1, %ymm4, %ymm4
vmulpd	%ymm1, %ymm5, %ymm5
vmulpd	%ymm1, %ymm6, %ymm6
vmovupd	%ymm3, 264(%r10,%r14,8)
vmovupd	%ymm4, 296(%r10,%r14,8)
vmovupd	%ymm5, 328(%r10,%r14,8)
vmovupd	%ymm6, 360(%r10,%r14,8)
vmovupd	392(%r11,%r14,8), %ymm3
vmovupd	424(%r11,%r14,8), %ymm4
vmovupd	456(%r11,%r14,8), %ymm5
vmovupd	488(%r11,%r14,8), %ymm6
vaddpd	384(%r11,%r14,8), %ymm3, %ymm3
vaddpd	416(%r11,%r14,8), %ymm4, %ymm4
vaddpd	448(%r11,%r14,8), %ymm5, %ymm5
vaddpd	480(%r11,%r14,8), %ymm6, %ymm6
vaddpd	400(%r11,%r14,8), %ymm3, %ymm3
vaddpd	432(%r11,%r14,8), %ymm4, %ymm4
vaddpd	464(%r11,%r14,8), %ymm5, %ymm5
vaddpd	496(%r11,%r14,8), %ymm6, %ymm6
vaddpd	10792(%r11,%r14,8), %ymm3, %ymm3
vaddpd	10824(%r11,%r14,8), %ymm4, %ymm4
vaddpd	10856(%r11,%r14,8), %ymm5, %ymm5
vaddpd	10888(%r11,%r14,8), %ymm6, %ymm6
vaddpd	-10008(%r11,%r14,8), %ymm3, %ymm3
vaddpd	-9976(%r11,%r14,8), %ymm4, %ymm4
vaddpd	-9944(%r11,%r14,8), %ymm5, %ymm5
vaddpd	-9912(%r11,%r14,8), %ymm6, %ymm6
vmulpd	%ymm1, %ymm3, %ymm3
vmulpd	%ymm1, %ymm4, %ymm4
vmulpd	%ymm1, %ymm5, %ymm5
vmulpd	%ymm1, %ymm6, %ymm6
vmovupd	%ymm3, 392(%r10,%r14,8)
vmovupd	%ymm4, 424(%r10,%r14,8)
vmovupd	%ymm5, 456(%r10,%r14,8)
vmovupd	%ymm6, 488(%r10,%r14,8)
vmovupd	520(%r11,%r14,8), %ymm3
vmovupd	552(%r11,%r14,8), %ymm4
vmovupd	584(%r11,%r14,8), %ymm5
vmovupd	616(%r11,%r14,8), %ymm6
vaddpd	512(%r11,%r14,8), %ymm3, %ymm3
vaddpd	544(%r11,%r14,8), %ymm4, %ymm4
vaddpd	576(%r11,%r14,8), %ymm5, %ymm5
vaddpd	608(%r11,%r14,8), %ymm6, %ymm6
vaddpd	528(%r11,%r14,8), %ymm3, %ymm3
vaddpd	560(%r11,%r14,8), %ymm4, %ymm4
vaddpd	592(%r11,%r14,8), %ymm5, %ymm5
vaddpd	624(%r11,%r14,8), %ymm6, %ymm6
vaddpd	10920(%r11,%r14,8), %ymm3, %ymm3
vaddpd	10952(%r11,%r14,8), %ymm4, %ymm4
vaddpd	10984(%r11,%r14,8), %ymm5, %ymm5
vaddpd	11016(%r11,%r14,8), %ymm6, %ymm6
vaddpd	-9880(%r11,%r14,8), %ymm3, %ymm3
vaddpd	-9848(%r11,%r14,8), %ymm4, %ymm4
vaddpd	-9816(%r11,%r14,8), %ymm5, %ymm5
vaddpd	-9784(%r11,%r14,8), %ymm6, %ymm6
vmulpd	%ymm1, %ymm3, %ymm3
vmulpd	%ymm1, %ymm4, %ymm4
vmulpd	%ymm1, %ymm5, %ymm5
vmulpd	%ymm1, %ymm6, %ymm6
vmovupd	%ymm3, 520(%r10,%r14,8)
vmovupd	%ymm4, 552(%r10,%r14,8)
vmovupd	%ymm5, 584(%r10,%r14,8)
vmovupd	%ymm6, 616(%r10,%r14,8)
vmovupd	648(%r11,%r14,8), %ymm3
vmovupd	680(%r11,%r14,8), %ymm4
vmovupd	712(%r11,%r14,8), %ymm5
vmovupd	744(%r11,%r14,8), %ymm6
vaddpd	640(%r11,%r14,8), %ymm3, %ymm3
vaddpd	672(%r11,%r14,8), %ymm4, %ymm4
vaddpd	704(%r11,%r14,8), %ymm5, %ymm5
vaddpd	736(%r11,%r14,8), %ymm6, %ymm6
vaddpd	656(%r11,%r14,8), %ymm3, %ymm3
vaddpd	688(%r11,%r14,8), %ymm4, %ymm4
vaddpd	720(%r11,%r14,8), %ymm5, %ymm5
vaddpd	752(%r11,%r14,8), %ymm6, %ymm6
vaddpd	11048(%r11,%r14,8), %ymm3, %ymm3
vaddpd	11080(%r11,%r14,8), %ymm4, %ymm4
vaddpd	11112(%r11,%r14,8), %ymm5, %ymm5
vaddpd	11144(%r11,%r14,8), %ymm6, %ymm6
vaddpd	-9752(%r11,%r14,8), %ymm3, %ymm3
vaddpd	-9720(%r11,%r14,8), %ymm4, %ymm4
vaddpd	-9688(%r11,%r14,8), %ymm5, %ymm5
vaddpd	-9656(%r11,%r14,8), %ymm6, %ymm6
vmulpd	%ymm1, %ymm3, %ymm3
vmulpd	%ymm1, %ymm4, %ymm4
vmulpd	%ymm1, %ymm5, %ymm5
vmulpd	%ymm1, %ymm6, %ymm6
vmovupd	%ymm3, 648(%r10,%r14,8)
vmovupd	%ymm4, 680(%r10,%r14,8)
vmovupd	%ymm5, 712(%r10,%r14,8)
vmovupd	%ymm6, 744(%r10,%r14,8)
vmovupd	776(%r11,%r14,8), %ymm3
vmovupd	808(%r11,%r14,8), %ymm4
vmovupd	840(%r11,%r14,8), %ymm5
vmovupd	872(%r11,%r14,8), %ymm6
vaddpd	768(%r11,%r14,8), %ymm3, %ymm3
vaddpd	800(%r11,%r14,8), %ymm4, %ymm4
vaddpd	832(%r11,%r14,8), %ymm5, %ymm5
vaddpd	864(%r11,%r14,8), %ymm6, %ymm6
vaddpd	784(%r11,%r14,8), %ymm3, %ymm3
vaddpd	816(%r11,%r14,8), %ymm4, %ymm4
vaddpd	848(%r11,%r14,8), %ymm5, %ymm5
vaddpd	880(%r11,%r14,8), %ymm6, %ymm6
vaddpd	11176(%r11,%r14,8), %ymm3, %ymm3
vaddpd	11208(%r11,%r14,8), %ymm4, %ymm4
vaddpd	11240(%r11,%r14,8), %ymm5, %ymm5
vaddpd	11272(%r11,%r14,8), %ymm6, %ymm6
vaddpd	-9624(%r11,%r14,8), %ymm3, %ymm3
vaddpd	-9592(%r11,%r14,8), %ymm4, %ymm4
vaddpd	-9560(%r11,%r14,8), %ymm5, %ymm5
vaddpd	-9528(%r11,%r14,8), %ymm6, %ymm6
vmulpd	%ymm1, %ymm3, %ymm3
vmulpd	%ymm1, %ymm4, %ymm4
vmulpd	%ymm1, %ymm5, %ymm5
vmulpd	%ymm1, %ymm6, %ymm6
vmovupd	%ymm3, 776(%r10,%r14,8)
vmovupd	%ymm4, 808(%r10,%r14,8)
vmovupd	%ymm5, 840(%r10,%r14,8)
vmovupd	%ymm6, 872(%r10,%r14,8)
vmovupd	904(%r11,%r14,8), %ymm3
vmovupd	936(%r11,%r14,8), %ymm4
vmovupd	968(%r11,%r14,8), %ymm5
vmovupd	1000(%r11,%r14,8), %ymm6
vaddpd	896(%r11,%r14,8), %ymm3, %ymm3
vaddpd	928(%r11,%r14,8), %ymm4, %ymm4
vaddpd	960(%r11,%r14,8), %ymm5, %ymm5
vaddpd	992(%r11,%r14,8), %ymm6, %ymm6
vaddpd	912(%r11,%r14,8), %ymm3, %ymm3
vaddpd	944(%r11,%r14,8), %ymm4, %ymm4
vaddpd	976(%r11,%r14,8), %ymm5, %ymm5
vaddpd	1008(%r11,%r14,8), %ymm6, %ymm6
vaddpd	11304(%r11,%r14,8), %ymm3, %ymm3
vaddpd	11336(%r11,%r14,8), %ymm4, %ymm4
vaddpd	11368(%r11,%r14,8), %ymm5, %ymm5
vaddpd	11400(%r11,%r14,8), %ymm6, %ymm6
vaddpd	-9496(%r11,%r14,8), %ymm3, %ymm3
vaddpd	-9464(%r11,%r14,8), %ymm4, %ymm4
vaddpd	-9432(%r11,%r14,8), %ymm5, %ymm5
vaddpd	-9400(%r11,%r14,8), %ymm6, %ymm6
vmulpd	%ymm1, %ymm3, %ymm3
vmulpd	%ymm1, %ymm4, %ymm4
vmulpd	%ymm1, %ymm5, %ymm5
vmulpd	%ymm1, %ymm6, %ymm6
vmovupd	%ymm3, 904(%r10,%r14,8)
vmovupd	%ymm4, 936(%r10,%r14,8)
vmovupd	%ymm5, 968(%r10,%r14,8)
vmovupd	%ymm6, 1000(%r10,%r14,8)
vmovupd	1032(%r11,%r14,8), %ymm3
vmovupd	1064(%r11,%r14,8), %ymm4
vmovupd	1096(%r11,%r14,8), %ymm5
vmovupd	1128(%r11,%r14,8), %ymm6
vaddpd	1024(%r11,%r14,8), %ymm3, %ymm3
vaddpd	1056(%r11,%r14,8), %ymm4, %ymm4
vaddpd	1088(%r11,%r14,8), %ymm5, %ymm5
vaddpd	1120(%r11,%r14,8), %ymm6, %ymm6
vaddpd	1040(%r11,%r14,8), %ymm3, %ymm3
vaddpd	1072(%r11,%r14,8), %ymm4, %ymm4
vaddpd	1104(%r11,%r14,8), %ymm5, %ymm5
vaddpd	1136(%r11,%r14,8), %ymm6, %ymm6
vaddpd	11432(%r11,%r14,8), %ymm3, %ymm3
vaddpd	11464(%r11,%r14,8), %ymm4, %ymm4
vaddpd	11496(%r11,%r14,8), %ymm5, %ymm5
vaddpd	11528(%r11,%r14,8), %ymm6, %ymm6
vaddpd	-9368(%r11,%r14,8), %ymm3, %ymm3
vaddpd	-9336(%r11,%r14,8), %ymm4, %ymm4
vaddpd	-9304(%r11,%r14,8), %ymm5, %ymm5
vaddpd	-9272(%r11,%r14,8), %ymm6, %ymm6
vmulpd	%ymm1, %ymm3, %ymm3
vmulpd	%ymm1, %ymm4, %ymm4
vmulpd	%ymm1, %ymm5, %ymm5
vmulpd	%ymm1, %ymm6, %ymm6
vmovupd	%ymm3, 1032(%r10,%r14,8)
vmovupd	%ymm4, 1064(%r10,%r14,8)
vmovupd	%ymm5, 1096(%r10,%r14,8)
vmovupd	%ymm6, 1128(%r10,%r14,8)
vmovupd	1160(%r11,%r14,8), %ymm3
vmovupd	1192(%r11,%r14,8), %ymm4
vmovupd	1224(%r11,%r14,8), %ymm5
vmovupd	1256(%r11,%r14,8), %ymm6
vaddpd	1152(%r11,%r14,8), %ymm3, %ymm3
vaddpd	1184(%r11,%r14,8), %ymm4, %ymm4
vaddpd	1216(%r11,%r14,8), %ymm5, %ymm5
vaddpd	1248(%r11,%r14,8), %ymm6, %ymm6
vaddpd	1168(%r11,%r14,8), %ymm3, %ymm3
vaddpd	1200(%r11,%r14,8), %ymm4, %ymm4
vaddpd	1232(%r11,%r14,8), %ymm5, %ymm5
vaddpd	1264(%r11,%r14,8), %ymm6, %ymm6
vaddpd	11560(%r11,%r14,8), %ymm3, %ymm3
vaddpd	11592(%r11,%r14,8), %ymm4, %ymm4
vaddpd	11624(%r11,%r14,8), %ymm5, %ymm5
vaddpd	11656(%r11,%r14,8), %ymm6, %ymm6
vaddpd	-9240(%r11,%r14,8), %ymm3, %ymm3
vaddpd	-9208(%r11,%r14,8), %ymm4, %ymm4
vaddpd	-9176(%r11,%r14,8), %ymm5, %ymm5
vaddpd	-9144(%r11,%r14,8), %ymm6, %ymm6
vmulpd	%ymm1, %ymm3, %ymm3
vmulpd	%ymm1, %ymm4, %ymm4
vmulpd	%ymm1, %ymm5, %ymm5
vmulpd	%ymm1, %ymm6, %ymm6
vmovupd	%ymm3, 1160(%r10,%r14,8)
vmovupd	%ymm4, 1192(%r10,%r14,8)
vmovupd	%ymm5, 1224(%r10,%r14,8)
vmovupd	%ymm6, 1256(%r10,%r14,8)
vmovupd	1288(%r11,%r14,8), %ymm3
vmovupd	1320(%r11,%r14,8), %ymm4
vmovupd	1352(%r11,%r14,8), %ymm5
vmovupd	1384(%r11,%r14,8), %ymm6
vaddpd	1280(%r11,%r14,8), %ymm3, %ymm3
vaddpd	1312(%r11,%r14,8), %ymm4, %ymm4
vaddpd	1344(%r11,%r14,8), %ymm5, %ymm5
vaddpd	1376(%r11,%r14,8), %ymm6, %ymm6
vaddpd	1296(%r11,%r14,8), %ymm3, %ymm3
vaddpd	1328(%r11,%r14,8), %ymm4, %ymm4
vaddpd	1360(%r11,%r14,8), %ymm5, %ymm5
vaddpd	1392(%r11,%r14,8), %ymm6, %ymm6
vaddpd	11688(%r11,%r14,8), %ymm3, %ymm3
vaddpd	11720(%r11,%r14,8), %ymm4, %ymm4
vaddpd	11752(%r11,%r14,8), %ymm5, %ymm5
vaddpd	11784(%r11,%r14,8), %ymm6, %ymm6
vaddpd	-9112(%r11,%r14,8), %ymm3, %ymm3
vaddpd	-9080(%r11,%r14,8), %ymm4, %ymm4
vaddpd	-9048(%r11,%r14,8), %ymm5, %ymm5
vaddpd	-9016(%r11,%r14,8), %ymm6, %ymm6
vmulpd	%ymm1, %ymm3, %ymm3
vmulpd	%ymm1, %ymm4, %ymm4
vmulpd	%ymm1, %ymm5, %ymm5
vmulpd	%ymm1, %ymm6, %ymm6
vmovupd	%ymm3, 1288(%r10,%r14,8)
vmovupd	%ymm4, 1320(%r10,%r14,8)
vmovupd	%ymm5, 1352(%r10,%r14,8)
vmovupd	%ymm6, 1384(%r10,%r14,8)
vmovupd	1416(%r11,%r14,8), %ymm3
vmovupd	1448(%r11,%r14,8), %ymm4
vmovupd	1480(%r11,%r14,8), %ymm5
vmovupd	1512(%r11,%r14,8), %ymm6
vaddpd	1408(%r11,%r14,8), %ymm3, %ymm3
vaddpd	1440(%r11,%r14,8), %ymm4, %ymm4
vaddpd	1472(%r11,%r14,8), %ymm5, %ymm5
vaddpd	1504(%r11,%r14,8), %ymm6, %ymm6
vaddpd	1424(%r11,%r14,8), %ymm3, %ymm3
vaddpd	1456(%r11,%r14,8), %ymm4, %ymm4
vaddpd	1488(%r11,%r14,8), %ymm5, %ymm5
vaddpd	1520(%r11,%r14,8), %ymm6, %ymm6
vaddpd	11816(%r11,%r14,8), %ymm3, %ymm3
vaddpd	11848(%r11,%r14,8), %ymm4, %ymm4
vaddpd	11880(%r11,%r14,8), %ymm5, %ymm5
vaddpd	11912(%r11,%r14,8), %ymm6, %ymm6
vaddpd	-8984(%r11,%r14,8), %ymm3, %ymm3
vaddpd	-8952(%r11,%r14,8), %ymm4, %ymm4
vaddpd	-8920(%r11,%r14,8), %ymm5, %ymm5
vaddpd	-8888(%r11,%r14,8), %ymm6, %ymm6
vmulpd	%ymm1, %ymm3, %ymm3
vmulpd	%ymm1, %ymm4, %ymm4
vmulpd	%ymm1, %ymm5, %ymm5
vmulpd	%ymm1, %ymm6, %ymm6
vmovupd	%ymm3, 1416(%r10,%r14,8)
vmovupd	%ymm4, 1448(%r10,%r14,8)
vmovupd	%ymm5, 1480(%r10,%r14,8)
vmovupd	%ymm6, 1512(%r10,%r14,8)
vmovupd	1544(%r11,%r14,8), %ymm3
vmovupd	1576(%r11,%r14,8), %ymm4
vmovupd	1608(%r11,%r14,8), %ymm5
vmovupd	1640(%r11,%r14,8), %ymm6
vaddpd	1536(%r11,%r14,8), %ymm3, %ymm3
vaddpd	1568(%r11,%r14,8), %ymm4, %ymm4
vaddpd	1600(%r11,%r14,8), %ymm5, %ymm5
vaddpd	1632(%r11,%r14,8), %ymm6, %ymm6
vaddpd	1552(%r11,%r14,8), %ymm3, %ymm3
vaddpd	1584(%r11,%r14,8), %ymm4, %ymm4
vaddpd	1616(%r11,%r14,8), %ymm5, %ymm5
vaddpd	1648(%r11,%r14,8), %ymm6, %ymm6
vaddpd	11944(%r11,%r14,8), %ymm3, %ymm3
vaddpd	11976(%r11,%r14,8), %ymm4, %ymm4
vaddpd	12008(%r11,%r14,8), %ymm5, %ymm5
vaddpd	12040(%r11,%r14,8), %ymm6, %ymm6
vaddpd	-8856(%r11,%r14,8), %ymm3, %ymm3
vaddpd	-8824(%r11,%r14,8), %ymm4, %ymm4
vaddpd	-8792(%r11,%r14,8), %ymm5, %ymm5
vaddpd	-8760(%r11,%r14,8), %ymm6, %ymm6
vmulpd	%ymm1, %ymm3, %ymm3
vmulpd	%ymm1, %ymm4, %ymm4
vmulpd	%ymm1, %ymm5, %ymm5
vmulpd	%ymm1, %ymm6, %ymm6
vmovupd	%ymm3, 1544(%r10,%r14,8)
vmovupd	%ymm4, 1576(%r10,%r14,8)
vmovupd	%ymm5, 1608(%r10,%r14,8)
vmovupd	%ymm6, 1640(%r10,%r14,8)
vmovupd	1672(%r11,%r14,8), %ymm3
vmovupd	1704(%r11,%r14,8), %ymm4
vmovupd	1736(%r11,%r14,8), %ymm5
vmovupd	1768(%r11,%r14,8), %ymm6
vaddpd	1664(%r11,%r14,8), %ymm3, %ymm3
vaddpd	1696(%r11,%r14,8), %ymm4, %ymm4
vaddpd	1728(%r11,%r14,8), %ymm5, %ymm5
vaddpd	1760(%r11,%r14,8), %ymm6, %ymm6
vaddpd	1680(%r11,%r14,8), %ymm3, %ymm3
vaddpd	1712(%r11,%r14,8), %ymm4, %ymm4
vaddpd	1744(%r11,%r14,8), %ymm5, %ymm5
vaddpd	1776(%r11,%r14,8), %ymm6, %ymm6
vaddpd	12072(%r11,%r14,8), %ymm3, %ymm3
vaddpd	12104(%r11,%r14,8), %ymm4, %ymm4
vaddpd	12136(%r11,%r14,8), %ymm5, %ymm5
vaddpd	12168(%r11,%r14,8), %ymm6, %ymm6
vaddpd	-8728(%r11,%r14,8), %ymm3, %ymm3
vaddpd	-8696(%r11,%r14,8), %ymm4, %ymm4
vaddpd	-8664(%r11,%r14,8), %ymm5, %ymm5
vaddpd	-8632(%r11,%r14,8), %ymm6, %ymm6
vmulpd	%ymm1, %ymm3, %ymm3
vmulpd	%ymm1, %ymm4, %ymm4
vmulpd	%ymm1, %ymm5, %ymm5
vmulpd	%ymm1, %ymm6, %ymm6
vmovupd	%ymm3, 1672(%r10,%r14,8)
vmovupd	%ymm4, 1704(%r10,%r14,8)
vmovupd	%ymm5, 1736(%r10,%r14,8)
vmovupd	%ymm6, 1768(%r10,%r14,8)
vmovupd	1800(%r11,%r14,8), %ymm3
vmovupd	1832(%r11,%r14,8), %ymm4
vmovupd	1864(%r11,%r14,8), %ymm5
vmovupd	1896(%r11,%r14,8), %ymm6
vaddpd	1792(%r11,%r14,8), %ymm3, %ymm3
vaddpd	1824(%r11,%r14,8), %ymm4, %ymm4
vaddpd	1856(%r11,%r14,8), %ymm5, %ymm5
vaddpd	1888(%r11,%r14,8), %ymm6, %ymm6
vaddpd	1808(%r11,%r14,8), %ymm3, %ymm3
vaddpd	1840(%r11,%r14,8), %ymm4, %ymm4
vaddpd	1872(%r11,%r14,8), %ymm5, %ymm5
vaddpd	1904(%r11,%r14,8), %ymm6, %ymm6
vaddpd	12200(%r11,%r14,8), %ymm3, %ymm3
vaddpd	12232(%r11,%r14,8), %ymm4, %ymm4
vaddpd	12264(%r11,%r14,8), %ymm5, %ymm5
vaddpd	12296(%r11,%r14,8), %ymm6, %ymm6
vaddpd	-8600(%r11,%r14,8), %ymm3, %ymm3
vaddpd	-8568(%r11,%r14,8), %ymm4, %ymm4
vaddpd	-8536(%r11,%r14,8), %ymm5, %ymm5
vaddpd	-8504(%r11,%r14,8), %ymm6, %ymm6
vmulpd	%ymm1, %ymm3, %ymm3
vmulpd	%ymm1, %ymm4, %ymm4
vmulpd	%ymm1, %ymm5, %ymm5
vmulpd	%ymm1, %ymm6, %ymm6
vmovupd	%ymm3, 1800(%r10,%r14,8)
vmovupd	%ymm4, 1832(%r10,%r14,8)
vmovupd	%ymm5, 1864(%r10,%r14,8)
vmovupd	%ymm6, 1896(%r10,%r14,8)
vmovupd	1928(%r11,%r14,8), %ymm3
vmovupd	1960(%r11,%r14,8), %ymm4
vmovupd	1992(%r11,%r14,8), %ymm5
vmovupd	2024(%r11,%r14,8), %ymm6
vaddpd	1920(%r11,%r14,8), %ymm3, %ymm3
vaddpd	1952(%r11,%r14,8), %ymm4, %ymm4
vaddpd	1984(%r11,%r14,8), %ymm5, %ymm5
vaddpd	2016(%r11,%r14,8), %ymm6, %ymm6
vaddpd	1936(%r11,%r14,8), %ymm3, %ymm3
vaddpd	1968(%r11,%r14,8), %ymm4, %ymm4
vaddpd	2000(%r11,%r14,8), %ymm5, %ymm5
vaddpd	2032(%r11,%r14,8), %ymm6, %ymm6
vaddpd	12328(%r11,%r14,8), %ymm3, %ymm3
vaddpd	12360(%r11,%r14,8), %ymm4, %ymm4
vaddpd	12392(%r11,%r14,8), %ymm5, %ymm5
vaddpd	12424(%r11,%r14,8), %ymm6, %ymm6
vaddpd	-8472(%r11,%r14,8), %ymm3, %ymm3
vaddpd	-8440(%r11,%r14,8), %ymm4, %ymm4
vaddpd	-8408(%r11,%r14,8), %ymm5, %ymm5
vaddpd	-8376(%r11,%r14,8), %ymm6, %ymm6
vmulpd	%ymm1, %ymm3, %ymm3
vmulpd	%ymm1, %ymm4, %ymm4
vmulpd	%ymm1, %ymm5, %ymm5
vmovupd	%ymm3, 1928(%r10,%r14,8)
vmovupd	%ymm4, 1960(%r10,%r14,8)
vmulpd	%ymm1, %ymm6, %ymm3
vmovupd	%ymm5, 1992(%r10,%r14,8)
vmovupd	%ymm3, 2024(%r10,%r14,8)
addq	$256, %r14
jmp	LBB0_21
