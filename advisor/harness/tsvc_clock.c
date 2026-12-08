/* A clock() replacement for TSVC timing runs.

   llvm-test-suite's TSVC disables its timer (clock() is 0 unless USE_CLOCK),
   and with USE_CLOCK it prints each test's time as "%.2f" of clock() / 1e6,
   which is 10 ms resolution with CLOCKS_PER_SEC = 1e6. Built with
   -DUSE_CLOCK -Dclock=ua_tsvc_clock, tsc.inc calls this instead. It returns
   CLOCK_MONOTONIC nanoseconds, so the printed time is in milliseconds with
   10 us resolution, and wall time rather than process CPU time. Compiled
   separately (plain -O3), so it is never inlined into the advised code. */

#define _POSIX_C_SOURCE 199309L
#include <time.h>

clock_t ua_tsvc_clock(void) {
  struct timespec ts;
  clock_gettime(CLOCK_MONOTONIC, &ts);
  return (clock_t)ts.tv_sec * 1000000000 + ts.tv_nsec;
}
