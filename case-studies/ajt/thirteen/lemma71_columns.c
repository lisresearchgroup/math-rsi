#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <limits.h>

#define P 5
#define MAXT 4
#define MAXZ 256
#define MAXMASKWORDS 4

typedef struct { uint8_t x[4]; } Vec;
static Vec zvec[MAXZ];
static int nz;
static uint64_t goodmask[625][MAXMASKWORDS];
static Vec cols[156];
static int nproj;
static long long covered, reps;
static int min_solutions;
static long long nons;
static uint8_t first_bad[4][4];
static int first_bad_t;
static int cur_t;
static Vec chosen[4];

static int cmp_vec(const void *aa, const void *bb) {
    const Vec *a = (const Vec *)aa, *b = (const Vec *)bb;
    for (int i = 0; i < 4; ++i) if (a->x[i] != b->x[i]) return (int)a->x[i] - (int)b->x[i];
    return 0;
}

static int rank_vecs(Vec *vs, int n, int t) {
    uint8_t b[4][4] = {{0}};
    int r = 0;
    for (int q = 0; q < n; ++q) {
        uint8_t a[4]; memcpy(a, vs[q].x, 4);
        for (int p = 0; p < t; ++p) {
            if (!a[p]) continue;
            if (b[p][p]) {
                uint8_t f = a[p];
                for (int j = p; j < t; ++j)
                    a[j] = (uint8_t)((a[j] + P - f * b[p][j] % P) % P);
                --p;
                continue;
            }
            int inv = 1; while ((a[p] * inv) % P != 1) ++inv;
            for (int j = p; j < t; ++j) a[j] = (uint8_t)((a[j] * inv) % P);
            memcpy(b[p], a, 4);
            ++r;
            break;
        }
    }
    return r;
}

static int det(Vec *c, int t) {
    uint8_t a[4][4];
    for (int j = 0; j < t; ++j) for (int i = 0; i < t; ++i) a[i][j] = c[j].x[i];
    uint8_t b[4][4]; memcpy(b, a, sizeof(b));
    int d = 1;
    for (int p = 0; p < t; ++p) {
        int q = p; while (q < t && b[q][p] == 0) ++q;
        if (q == t) return 0;
        if (q != p) { for (int j = 0; j < t; ++j) { uint8_t tmp=b[p][j]; b[p][j]=b[q][j]; b[q][j]=tmp; } d = (P-d)%P; }
        d = d * b[p][p] % P;
        int inv=1; while ((b[p][p]*inv)%P != 1) ++inv;
        for (int i=p+1;i<t;++i) if (b[i][p]) {
            uint8_t f=(uint8_t)(b[i][p]*inv%P);
            for (int j=p;j<t;++j) b[i][j]=(uint8_t)((b[i][j]+P-f*b[p][j]%P)%P);
        }
    }
    return d;
}

static int row_code(Vec *c, int row, int t) { int q=0; for(int j=0;j<t;++j) q=q*5+c[j].x[row]; return q; }

static void assess(Vec *c, int t) {
    uint64_t mask[MAXMASKWORDS] = {~0ULL, ~0ULL, ~0ULL, ~0ULL};
    int words = (nz+63)/64;
    if (nz < 256 && nz % 64) mask[words-1] = (1ULL << (nz%64))-1;
    for (int i=0;i<t;++i) {
        int rc=row_code(c,i,t);
        for(int w=0;w<words;++w) mask[w] &= goodmask[rc][w];
    }
    int count=0; for(int w=0;w<words;++w) count += __builtin_popcountll(mask[w]);
    if (count < min_solutions) min_solutions=count;
    Vec found[MAXZ]; int nf=0, rank=0;
    for(int w=0;w<words && rank<t;++w) {
        uint64_t bits=mask[w];
        while(bits && rank<t) {
            int bit=__builtin_ctzll(bits); bits &= bits-1;
            found[nf]=zvec[w*64+bit]; ++nf;
            rank=rank_vecs(found,nf,t);
        }
    }
    if(rank<t) {
        ++nons;
        if(!first_bad_t) { first_bad_t=t; for(int j=0;j<t;++j) memcpy(first_bad[j],c[j].x,4); }
    }
}

static void rec_full(int depth, int t) {
    if (depth==t) { if(det(chosen,t)) { ++covered; assess(chosen,t); } return; }
    int total=1; for(int i=0;i<t;++i) total*=5;
    for(int code=1;code<total;++code) {
        int q=code; for(int i=t-1;i>=0;--i){chosen[depth].x[i]=q%5;q/=5;} chosen[depth].x[t]=0;
        if(depth==0 || rank_vecs(chosen,depth+1,t)==depth+1) rec_full(depth+1,t);
    }
}

static void rec_proj(int start, int depth) {
    if(depth==4) {
        ++reps;
        if(det(chosen,4)) { ++covered; assess(chosen,4); }
        return;
    }
    for(int i=start; i<=nproj-(4-depth); ++i) { chosen[depth]=cols[i]; rec_proj(i+1,depth+1); }
}

static void init_masks(int t) {
    nz=1; for(int i=0;i<t;++i) nz*=4;
    for(int q=0;q<nz;++q) { int a=q; for(int i=t-1;i>=0;--i){zvec[q].x[i]=(uint8_t)(a%4+1);a/=4;} }
    int total=1; for(int i=0;i<t;++i) total*=5;
    for(int code=0;code<total;++code) {
        uint8_t a[4]={0}; int q=code; for(int i=t-1;i>=0;--i){a[i]=q%5;q/=5;}
        for(int w=0;w<MAXMASKWORDS;++w) goodmask[code][w]=0;
        for(int k=0;k<nz;++k) { int s=0; for(int i=0;i<t;++i)s=(s+a[i]*zvec[k].x[i])%5; if(s) goodmask[code][k/64] |= 1ULL<<(k%64); }
    }
}

static void make_projective(void) {
    nproj=0;
    int total=625;
    for(int code=1;code<total;++code) {
        int q=code; Vec v={{0,0,0,0}}; for(int i=3;i>=0;--i){v.x[i]=q%5;q/=5;}
        int p=0; while(v.x[p]==0) ++p;
        int inv=1; while((v.x[p]*inv)%5!=1) ++inv;
        for(int i=p;i<4;++i) v.x[i]=(uint8_t)(v.x[i]*inv%5);
        int duplicate=0; for(int i=0;i<nproj;++i) if(!memcmp(cols[i].x,v.x,4)) {duplicate=1;break;}
        if(!duplicate) cols[nproj++]=v;
    }
    qsort(cols,nproj,sizeof(Vec),cmp_vec);
}

static void run(int t, int reduced) {
    memset(chosen,0,sizeof(chosen)); covered=reps=nons=0; min_solutions=INT_MAX; first_bad_t=0;
    cur_t=t; init_masks(t);
    if(reduced) { make_projective(); rec_proj(0,0); }
    else rec_full(0,t);
    printf("t=%d mode=%s\n",t,reduced?"column-normalized-and-column-sorted":"direct-GL");
    if(reduced) printf("  representatives_enumerated=%lld\n",reps);
    printf("  invertible_matrices_covered=%lld\n",covered);
    printf("  non_spanning=%lld\n",nons);
    printf("  minimum_solutions=%d\n",min_solutions);
    if(nons) {
        printf("  first_nonspanning_matrix_columns=");
        for(int j=0;j<t;++j){printf("[");for(int i=0;i<t;++i)printf("%d%s",first_bad[j][i],i+1==t?"":",");printf("]%s",j+1==t?"\n":" ");}
    }
}

int main(void) { run(2,0); run(3,0); run(4,1); return 0; }
