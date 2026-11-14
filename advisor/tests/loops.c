// Small, header-free loop zoo for exercising the driver without PolyBench.
// The trip counts come from argc so nothing folds away, except in small and
// scale.
#define N 512

double A[N][N], B[N][N], C[N][N], x[N], y[N];

static void gemm(int n, double alpha) {  // vectorized innermost loop
  for (int i = 0; i < n; i++)
    for (int k = 0; k < n; k++)
      for (int j = 0; j < n; j++)
        C[i][j] += alpha * A[i][k] * B[k][j];
}

static double dot(int n) {  // reduction: a loop-carried dependency chain
  double s = 0;
  for (int i = 0; i < n; i++)
    s += x[i] * y[i];
  return s;
}

static void small(void) {  // constant trip count of 4: fully unrolled at -O3
  for (int i = 0; i < 4; i++)
    y[i] = x[i] * 2.0;
}

static void stencil(int n) {  // loop-carried through memory: not vectorized
  for (int i = 1; i < n; i++)
    x[i] = x[i - 1] * 0.5 + y[i];
}

static void scale(void) {  // constant trip count, not a multiple of 8 or 16
  for (int i = 0; i < 1001; i++)
    C[0][i % N] *= 0.5;
}

int main(int argc, char **argv) {
  (void)argv;
  int n = argc * (N - 1);
  gemm(n, 1.5);
  small();
  stencil(n);
  scale();
  return (int)(dot(n) + C[1][2]);
}
