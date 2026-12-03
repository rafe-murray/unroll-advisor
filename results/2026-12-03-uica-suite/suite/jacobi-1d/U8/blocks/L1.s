vmovupd	-1008(%r13,%rdx,8), %ymm2
vmovupd	-976(%r13,%rdx,8), %ymm3
vmovupd	-944(%r13,%rdx,8), %ymm4
vmovupd	-912(%r13,%rdx,8), %ymm5
vaddpd	-1000(%r13,%rdx,8), %ymm2, %ymm2
vaddpd	-968(%r13,%rdx,8), %ymm3, %ymm3
vaddpd	-936(%r13,%rdx,8), %ymm4, %ymm4
vaddpd	-904(%r13,%rdx,8), %ymm5, %ymm5
vaddpd	-992(%r13,%rdx,8), %ymm2, %ymm2
vaddpd	-960(%r13,%rdx,8), %ymm3, %ymm3
vaddpd	-928(%r13,%rdx,8), %ymm4, %ymm4
vaddpd	-896(%r13,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 8(%r15,%rdx,8)
vmovupd	%ymm3, 40(%r15,%rdx,8)
vmovupd	%ymm4, 72(%r15,%rdx,8)
vmovupd	%ymm5, 104(%r15,%rdx,8)
vmovupd	-880(%r13,%rdx,8), %ymm2
vmovupd	-848(%r13,%rdx,8), %ymm3
vmovupd	-816(%r13,%rdx,8), %ymm4
vmovupd	-784(%r13,%rdx,8), %ymm5
vaddpd	-872(%r13,%rdx,8), %ymm2, %ymm2
vaddpd	-840(%r13,%rdx,8), %ymm3, %ymm3
vaddpd	-808(%r13,%rdx,8), %ymm4, %ymm4
vaddpd	-776(%r13,%rdx,8), %ymm5, %ymm5
vaddpd	-864(%r13,%rdx,8), %ymm2, %ymm2
vaddpd	-832(%r13,%rdx,8), %ymm3, %ymm3
vaddpd	-800(%r13,%rdx,8), %ymm4, %ymm4
vaddpd	-768(%r13,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 136(%r15,%rdx,8)
vmovupd	%ymm3, 168(%r15,%rdx,8)
vmovupd	%ymm4, 200(%r15,%rdx,8)
vmovupd	%ymm5, 232(%r15,%rdx,8)
vmovupd	-752(%r13,%rdx,8), %ymm2
vmovupd	-720(%r13,%rdx,8), %ymm3
vmovupd	-688(%r13,%rdx,8), %ymm4
vmovupd	-656(%r13,%rdx,8), %ymm5
vaddpd	-744(%r13,%rdx,8), %ymm2, %ymm2
vaddpd	-712(%r13,%rdx,8), %ymm3, %ymm3
vaddpd	-680(%r13,%rdx,8), %ymm4, %ymm4
vaddpd	-648(%r13,%rdx,8), %ymm5, %ymm5
vaddpd	-736(%r13,%rdx,8), %ymm2, %ymm2
vaddpd	-704(%r13,%rdx,8), %ymm3, %ymm3
vaddpd	-672(%r13,%rdx,8), %ymm4, %ymm4
vaddpd	-640(%r13,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 264(%r15,%rdx,8)
vmovupd	%ymm3, 296(%r15,%rdx,8)
vmovupd	%ymm4, 328(%r15,%rdx,8)
vmovupd	%ymm5, 360(%r15,%rdx,8)
vmovupd	-624(%r13,%rdx,8), %ymm2
vmovupd	-592(%r13,%rdx,8), %ymm3
vmovupd	-560(%r13,%rdx,8), %ymm4
vmovupd	-528(%r13,%rdx,8), %ymm5
vaddpd	-616(%r13,%rdx,8), %ymm2, %ymm2
vaddpd	-584(%r13,%rdx,8), %ymm3, %ymm3
vaddpd	-552(%r13,%rdx,8), %ymm4, %ymm4
vaddpd	-520(%r13,%rdx,8), %ymm5, %ymm5
vaddpd	-608(%r13,%rdx,8), %ymm2, %ymm2
vaddpd	-576(%r13,%rdx,8), %ymm3, %ymm3
vaddpd	-544(%r13,%rdx,8), %ymm4, %ymm4
vaddpd	-512(%r13,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmovupd	%ymm2, 392(%r15,%rdx,8)
vmovupd	%ymm3, 424(%r15,%rdx,8)
vmulpd	%ymm0, %ymm5, %ymm2
vmovupd	%ymm4, 456(%r15,%rdx,8)
vmovupd	%ymm2, 488(%r15,%rdx,8)
cmpq	$1920, %rdx
je	LBB0_11
vmovupd	-496(%r13,%rdx,8), %ymm2
vmovupd	-464(%r13,%rdx,8), %ymm3
vmovupd	-432(%r13,%rdx,8), %ymm4
vmovupd	-400(%r13,%rdx,8), %ymm5
vaddpd	-488(%r13,%rdx,8), %ymm2, %ymm2
vaddpd	-456(%r13,%rdx,8), %ymm3, %ymm3
vaddpd	-424(%r13,%rdx,8), %ymm4, %ymm4
vaddpd	-392(%r13,%rdx,8), %ymm5, %ymm5
vaddpd	-480(%r13,%rdx,8), %ymm2, %ymm2
vaddpd	-448(%r13,%rdx,8), %ymm3, %ymm3
vaddpd	-416(%r13,%rdx,8), %ymm4, %ymm4
vaddpd	-384(%r13,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 520(%r15,%rdx,8)
vmovupd	%ymm3, 552(%r15,%rdx,8)
vmovupd	%ymm4, 584(%r15,%rdx,8)
vmovupd	%ymm5, 616(%r15,%rdx,8)
vmovupd	-368(%r13,%rdx,8), %ymm2
vmovupd	-336(%r13,%rdx,8), %ymm3
vmovupd	-304(%r13,%rdx,8), %ymm4
vmovupd	-272(%r13,%rdx,8), %ymm5
vaddpd	-360(%r13,%rdx,8), %ymm2, %ymm2
vaddpd	-328(%r13,%rdx,8), %ymm3, %ymm3
vaddpd	-296(%r13,%rdx,8), %ymm4, %ymm4
vaddpd	-264(%r13,%rdx,8), %ymm5, %ymm5
vaddpd	-352(%r13,%rdx,8), %ymm2, %ymm2
vaddpd	-320(%r13,%rdx,8), %ymm3, %ymm3
vaddpd	-288(%r13,%rdx,8), %ymm4, %ymm4
vaddpd	-256(%r13,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 648(%r15,%rdx,8)
vmovupd	%ymm3, 680(%r15,%rdx,8)
vmovupd	%ymm4, 712(%r15,%rdx,8)
vmovupd	%ymm5, 744(%r15,%rdx,8)
vmovupd	-240(%r13,%rdx,8), %ymm2
vmovupd	-208(%r13,%rdx,8), %ymm3
vmovupd	-176(%r13,%rdx,8), %ymm4
vmovupd	-144(%r13,%rdx,8), %ymm5
vaddpd	-232(%r13,%rdx,8), %ymm2, %ymm2
vaddpd	-200(%r13,%rdx,8), %ymm3, %ymm3
vaddpd	-168(%r13,%rdx,8), %ymm4, %ymm4
vaddpd	-136(%r13,%rdx,8), %ymm5, %ymm5
vaddpd	-224(%r13,%rdx,8), %ymm2, %ymm2
vaddpd	-192(%r13,%rdx,8), %ymm3, %ymm3
vaddpd	-160(%r13,%rdx,8), %ymm4, %ymm4
vaddpd	-128(%r13,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 776(%r15,%rdx,8)
vmovupd	%ymm3, 808(%r15,%rdx,8)
vmovupd	%ymm4, 840(%r15,%rdx,8)
vmovupd	%ymm5, 872(%r15,%rdx,8)
vmovupd	-112(%r13,%rdx,8), %ymm2
vmovupd	-80(%r13,%rdx,8), %ymm3
vmovupd	-48(%r13,%rdx,8), %ymm4
vmovupd	-16(%r13,%rdx,8), %ymm5
vaddpd	-104(%r13,%rdx,8), %ymm2, %ymm2
vaddpd	-72(%r13,%rdx,8), %ymm3, %ymm3
vaddpd	-40(%r13,%rdx,8), %ymm4, %ymm4
vaddpd	-8(%r13,%rdx,8), %ymm5, %ymm5
vaddpd	-96(%r13,%rdx,8), %ymm2, %ymm2
vaddpd	-64(%r13,%rdx,8), %ymm3, %ymm3
vaddpd	-32(%r13,%rdx,8), %ymm4, %ymm4
vaddpd	(%r13,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmovupd	%ymm2, 904(%r15,%rdx,8)
vmovupd	%ymm3, 936(%r15,%rdx,8)
vmulpd	%ymm0, %ymm5, %ymm2
vmovupd	%ymm4, 968(%r15,%rdx,8)
vmovupd	%ymm2, 1000(%r15,%rdx,8)
subq	$-128, %rdx
jmp	LBB0_9
