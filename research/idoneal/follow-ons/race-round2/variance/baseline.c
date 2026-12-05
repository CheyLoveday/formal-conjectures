/* Certified comparison for the signed sum with linear zero multiplicities. */
#include <flint/acb.h>
#include <flint/arb.h>
#include <flint/dirichlet.h>
#include <flint/acb_dirichlet.h>
#include <stdio.h>

int main(void) {
    enum { PREC=144 };
    dirichlet_group_t G; dirichlet_char_t chi;
    dirichlet_group_init(G,4); dirichlet_char_init(chi,G); dirichlet_char_log(chi,G,3);
    acb_t s; acb_init(s); acb_one(s);
    acb_ptr jet = _acb_vec_init(2);
    acb_dirichlet_l_jet(jet,s,G,chi,0,2,PREC);
    arb_t sum, v, upper, lower;
    arb_init(sum); arb_init(v); arb_init(upper); arb_init(lower);
    arb_div(sum,acb_realref(jet+1),acb_realref(jet),PREC);
    arb_mul_2exp_si(sum,sum,1);
    arb_const_euler(v,PREC); arb_sub(sum,sum,v,PREC);
    arb_const_pi(v,PREC); arb_ui_div(v,4,v,PREC); arb_log(v,v,PREC); arb_add(sum,sum,v,PREC);
    arb_set_ui(upper,155567980); arb_div_ui(upper,upper,1000000000,PREC);
    arb_set_ui(lower,155567979); arb_div_ui(lower,lower,1000000000,PREC);
    int ok = arb_lt(lower,sum) && arb_lt(sum,upper);
    if(ok) printf("155567979 < 10^9 b < 155567980\n");
    arb_clear(lower); arb_clear(upper); arb_clear(v); arb_clear(sum);
    _acb_vec_clear(jet,2); acb_clear(s); dirichlet_char_clear(chi); dirichlet_group_clear(G);
    return ok ? 0 : 1;
}
