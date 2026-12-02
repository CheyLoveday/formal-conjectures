/* Rigorous endpoint tests for the Gaussian-smoothed logarithmic prime race. */
#include <flint/arb.h>
#include <stdio.h>
#include <stdlib.h>

static void amplitude(arb_t out, const arb_t t, const arb_t s, slong prec) {
    arb_t square, weight, norm;
    arb_init(square); arb_init(weight); arb_init(norm);
    arb_sqr(square,t,prec);
    arb_mul(weight,s,square,prec); arb_neg(weight,weight); arb_exp(weight,weight,prec);
    arb_one(norm); arb_mul_2exp_si(norm,norm,-2); arb_add(norm,norm,square,prec);
    arb_sqrt(norm,norm,prec); arb_div(out,weight,norm,prec); arb_mul_2exp_si(out,out,1);
    arb_clear(norm); arb_clear(weight); arb_clear(square);
}

int main(void) {
    enum { PREC=160 };
    arb_t low, high, t, a, head, tail, all, alpha, small, upper, lower, threshold;
    arb_init(low); arb_init(high); arb_init(t); arb_init(a); arb_init(head); arb_init(tail);
    arb_init(all); arb_init(alpha); arb_init(small); arb_init(upper); arb_init(lower); arb_init(threshold);
    arb_set_str(low,"0.00133666944130",PREC); arb_set_str(high,"0.00133666944240",PREC);
    long k, prev=0, count=0;
    while (scanf("%ld",&k)==1) {
        if (k<=prev || k>=(3000L<<42)) return 2;
        prev=k; arb_set_si(t,k); arb_add_error_2exp_si(t,0); arb_mul_2exp_si(t,t,-42);
        amplitude(a,t,low,PREC);
        if (count++ <64) arb_add(head,head,a,PREC); else arb_add(tail,tail,a,PREC);
        amplitude(a,t,high,PREC); arb_add(all,all,a,PREC);
    }
    if(count!=3130) return 3;
    const ulong M=500001;
    arb_set_ui(alpha,3); arb_div_ui(alpha,alpha,2*M*M+1,PREC); arb_sub_ui(alpha,alpha,1,PREC);
    arb_one(small); arb_mul_2exp_si(small,small,-200);
    arb_mul(upper,alpha,head,PREC); arb_add_ui(upper,upper,1,PREC);
    arb_add(upper,upper,tail,PREC); arb_add(upper,upper,small,PREC);
    arb_one(lower); arb_sub(lower,lower,all,PREC); arb_sub(lower,lower,small,PREC);
    arb_set_str(threshold,"0.00000000001",PREC); int ok=arb_gt(lower,threshold);
    arb_neg(threshold,threshold); ok=ok && arb_lt(upper,threshold);
    if(ok) puts("lower-end minimum < -1e-11; upper-end minimum > 1e-11");
    arb_clear(threshold); arb_clear(lower); arb_clear(upper); arb_clear(small); arb_clear(alpha);
    arb_clear(all); arb_clear(tail); arb_clear(head); arb_clear(a); arb_clear(t);
    arb_clear(high); arb_clear(low); return ok ? 0 : 1;
}
