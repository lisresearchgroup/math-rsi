/* Coordinator check (exact, exhaustive): AJT+(n) over F_5 for n = 2, 3, 4.
   Statement: for every A in GL_n(F_5) the solution set S(A) = {z : z and Az nowhere zero} spans F_5^n
   (equivalently: for every nonzero linear form gamma some solution has gamma(z) != 0).
   Enumeration: ALL n x n matrices over F_5 for n = 2, 3 (no symmetry used).
   For n = 4: all matrices whose rows are normalised (first nonzero entry 1) -- row scaling does not change S(A);
   156^4 row tuples, singular ones skipped; no other symmetry used.  */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define P 5
static int inv5[5] = {0, 1, 3, 2, 4};
static int rank_mod(int rows, int cols, int M[][4]) {
    int r = 0;
    for (int c = 0; c < cols && r < rows; c++) {
        int piv = -1;
        for (int i = r; i < rows; i++) if (M[i][c]) { piv = i; break; }
        if (piv < 0) continue;
        if (piv != r) for (int j = 0; j < cols; j++) { int t = M[r][j]; M[r][j] = M[piv][j]; M[piv][j] = t; }
        int iv = inv5[M[r][c]];
        for (int j = 0; j < cols; j++) M[r][j] = M[r][j] * iv % P;
        for (int i = 0; i < rows; i++) if (i != r && M[i][c]) { int f = M[i][c]; for (int j = 0; j < cols; j++) M[i][j] = (M[i][j] + (P - f) * M[r][j]) % P; }
        r++;
    }
    return r;
}
/* incremental span of solutions: keep an echelon basis */
static int add_vec(int n, int B[][4], int *rk, const int *v) {
    int w[4]; memcpy(w, v, sizeof(int) * n);
    for (int i = 0; i < *rk; i++) { int lead = -1; for (int j = 0; j < n; j++) if (B[i][j]) { lead = j; break; }
        if (w[lead]) { int f = w[lead]; for (int j = 0; j < n; j++) w[j] = (w[j] + (P - f) * B[i][j]) % P; } }
    int lead = -1; for (int j = 0; j < n; j++) if (w[j]) { lead = j; break; }
    if (lead < 0) return 0;
    int iv = inv5[w[lead]]; for (int j = 0; j < n; j++) w[j] = w[j] * iv % P;
    memcpy(B[*rk], w, sizeof(int) * n); (*rk)++; return 1;
}
static long long check(int n, int A[4][4], long long *minsol) {
    /* returns 1 if S(A) spans; solutions enumerated with z_0 = 1 */
    int B[4][4]; int rk = 0; long long cnt = 0;
    int z[4]; z[0] = 1; int lim = 1; for (int i = 1; i < n; i++) lim *= 4;
    for (int code = 0; code < lim; code++) {
        int c = code; for (int i = 1; i < n; i++) { z[i] = 1 + c % 4; c /= 4; }
        int ok = 1;
        for (int i = 0; i < n && ok; i++) { int s = 0; for (int j = 0; j < n; j++) s += A[i][j] * z[j]; if (s % P == 0) ok = 0; }
        if (ok) { cnt++; if (rk < n) add_vec(n, B, &rk, z); }
    }
    if (cnt < *minsol) *minsol = cnt;
    return rk == n;
}
int main(int argc, char **argv) {
    int n = atoi(argv[1]);
    long long tot = 0, bad = 0, minsol = 1LL << 60;
    int A[4][4], M[4][4];
    if (n <= 3) {
        long long lim = 1; for (int i = 0; i < n * n; i++) lim *= P;
        for (long long code = 0; code < lim; code++) {
            long long c = code; for (int i = 0; i < n; i++) for (int j = 0; j < n; j++) { A[i][j] = c % P; c /= P; }
            memcpy(M, A, sizeof(A)); if (rank_mod(n, n, M) < n) continue;
            tot++; if (!check(n, A, &minsol)) { bad++; if (bad <= 5) { printf("NOT SPANNING:"); for (int i = 0; i < n; i++) for (int j = 0; j < n; j++) printf(" %d", A[i][j]); printf("\n"); } }
        }
    } else {
        /* normalised rows: first nonzero entry 1 */
        static int rows[156][4]; int nr = 0;
        for (int code = 1; code < 625; code++) { int v[4], c = code; for (int j = 0; j < 4; j++) { v[j] = c % P; c /= P; }
            int lead = -1; for (int j = 0; j < 4; j++) if (v[j]) { lead = j; break; } if (v[lead] != 1) continue; memcpy(rows[nr++], v, sizeof(v)); }
        if (nr != 156) return 2;
        for (int a = 0; a < nr; a++) for (int b = 0; b < nr; b++) { if (b == a) continue;
            for (int c = 0; c < nr; c++) { if (c == a || c == b) continue;
                for (int d = 0; d < nr; d++) { if (d == a || d == b || d == c) continue;
                    memcpy(A[0], rows[a], 16); memcpy(A[1], rows[b], 16); memcpy(A[2], rows[c], 16); memcpy(A[3], rows[d], 16);
                    memcpy(M, A, sizeof(A)); if (rank_mod(4, 4, M) < 4) continue;
                    tot++; if (!check(4, A, &minsol)) { bad++; if (bad <= 5) { printf("NOT SPANNING:"); for (int i = 0; i < 4; i++) for (int j = 0; j < 4; j++) printf(" %d", A[i][j]); printf("\n"); } }
                } } }
    }
    printf("n=%d: invertible matrices checked %lld%s; solution set not spanning: %lld; min #solutions with z_0=1: %lld\n", n, tot, n == 4 ? " (rows normalised; x 4^4 = all of GL_4)" : "", bad, minsol);
    return bad != 0;
}
