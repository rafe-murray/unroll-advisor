vmovupd	-1008(%r14,%rdx,8), %ymm2
vmovupd	-976(%r14,%rdx,8), %ymm3
vmovupd	-944(%r14,%rdx,8), %ymm4
vmovupd	-912(%r14,%rdx,8), %ymm5
vaddpd	-1000(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	-968(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	-936(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	-904(%r14,%rdx,8), %ymm5, %ymm5
vaddpd	-992(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	-960(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	-928(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	-896(%r14,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 8(%rbx,%rdx,8)
vmovupd	%ymm3, 40(%rbx,%rdx,8)
vmovupd	%ymm4, 72(%rbx,%rdx,8)
vmovupd	%ymm5, 104(%rbx,%rdx,8)
vmovupd	-880(%r14,%rdx,8), %ymm2
vmovupd	-848(%r14,%rdx,8), %ymm3
vmovupd	-816(%r14,%rdx,8), %ymm4
vmovupd	-784(%r14,%rdx,8), %ymm5
vaddpd	-872(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	-840(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	-808(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	-776(%r14,%rdx,8), %ymm5, %ymm5
vaddpd	-864(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	-832(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	-800(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	-768(%r14,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 136(%rbx,%rdx,8)
vmovupd	%ymm3, 168(%rbx,%rdx,8)
vmovupd	%ymm4, 200(%rbx,%rdx,8)
vmovupd	%ymm5, 232(%rbx,%rdx,8)
vmovupd	-752(%r14,%rdx,8), %ymm2
vmovupd	-720(%r14,%rdx,8), %ymm3
vmovupd	-688(%r14,%rdx,8), %ymm4
vmovupd	-656(%r14,%rdx,8), %ymm5
vaddpd	-744(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	-712(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	-680(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	-648(%r14,%rdx,8), %ymm5, %ymm5
vaddpd	-736(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	-704(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	-672(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	-640(%r14,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 264(%rbx,%rdx,8)
vmovupd	%ymm3, 296(%rbx,%rdx,8)
vmovupd	%ymm4, 328(%rbx,%rdx,8)
vmovupd	%ymm5, 360(%rbx,%rdx,8)
vmovupd	-624(%r14,%rdx,8), %ymm2
vmovupd	-592(%r14,%rdx,8), %ymm3
vmovupd	-560(%r14,%rdx,8), %ymm4
vmovupd	-528(%r14,%rdx,8), %ymm5
vaddpd	-616(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	-584(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	-552(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	-520(%r14,%rdx,8), %ymm5, %ymm5
vaddpd	-608(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	-576(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	-544(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	-512(%r14,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmovupd	%ymm2, 392(%rbx,%rdx,8)
vmovupd	%ymm3, 424(%rbx,%rdx,8)
vmulpd	%ymm0, %ymm5, %ymm2
vmovupd	%ymm4, 456(%rbx,%rdx,8)
vmovupd	%ymm2, 488(%rbx,%rdx,8)
cmpq	$1920, %rdx
je	LBB0_20
vmovupd	-496(%r14,%rdx,8), %ymm2
vmovupd	-464(%r14,%rdx,8), %ymm3
vmovupd	-432(%r14,%rdx,8), %ymm4
vmovupd	-400(%r14,%rdx,8), %ymm5
vaddpd	-488(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	-456(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	-424(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	-392(%r14,%rdx,8), %ymm5, %ymm5
vaddpd	-480(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	-448(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	-416(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	-384(%r14,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 520(%rbx,%rdx,8)
vmovupd	%ymm3, 552(%rbx,%rdx,8)
vmovupd	%ymm4, 584(%rbx,%rdx,8)
vmovupd	%ymm5, 616(%rbx,%rdx,8)
vmovupd	-368(%r14,%rdx,8), %ymm2
vmovupd	-336(%r14,%rdx,8), %ymm3
vmovupd	-304(%r14,%rdx,8), %ymm4
vmovupd	-272(%r14,%rdx,8), %ymm5
vaddpd	-360(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	-328(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	-296(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	-264(%r14,%rdx,8), %ymm5, %ymm5
vaddpd	-352(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	-320(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	-288(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	-256(%r14,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 648(%rbx,%rdx,8)
vmovupd	%ymm3, 680(%rbx,%rdx,8)
vmovupd	%ymm4, 712(%rbx,%rdx,8)
vmovupd	%ymm5, 744(%rbx,%rdx,8)
vmovupd	-240(%r14,%rdx,8), %ymm2
vmovupd	-208(%r14,%rdx,8), %ymm3
vmovupd	-176(%r14,%rdx,8), %ymm4
vmovupd	-144(%r14,%rdx,8), %ymm5
vaddpd	-232(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	-200(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	-168(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	-136(%r14,%rdx,8), %ymm5, %ymm5
vaddpd	-224(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	-192(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	-160(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	-128(%r14,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 776(%rbx,%rdx,8)
vmovupd	%ymm3, 808(%rbx,%rdx,8)
vmovupd	%ymm4, 840(%rbx,%rdx,8)
vmovupd	%ymm5, 872(%rbx,%rdx,8)
vmovupd	-112(%r14,%rdx,8), %ymm2
vmovupd	-80(%r14,%rdx,8), %ymm3
vmovupd	-48(%r14,%rdx,8), %ymm4
vmovupd	-16(%r14,%rdx,8), %ymm5
vaddpd	-104(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	-72(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	-40(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	-8(%r14,%rdx,8), %ymm5, %ymm5
vaddpd	-96(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	-64(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	-32(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	(%r14,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmovupd	%ymm2, 904(%rbx,%rdx,8)
vmovupd	%ymm3, 936(%rbx,%rdx,8)
vmulpd	%ymm0, %ymm5, %ymm2
vmovupd	%ymm4, 968(%rbx,%rdx,8)
vmovupd	%ymm2, 1000(%rbx,%rdx,8)
subq	$-128, %rdx
jmp	LBB0_18
