/* Check the Hardy Z sign on each entire positive candidate interval. */
#include <flint/acb.h>
#include <flint/acb_dirichlet.h>
#include <flint/dirichlet.h>
#include <flint/fmpz.h>
#include <stdio.h>

int main(void) {
    enum { BITS=256, PREC=96 };
    dirichlet_group_t group; dirichlet_char_t chi;
    dirichlet_group_init(group,4); dirichlet_char_init(chi,group);
    dirichlet_char_log(chi,group,3);
    acb_t t,z; acb_init(t); acb_init(z);
    arb_t error,threshold; arb_init(error);arb_init(threshold);
    arb_one(threshold);arb_mul_2exp_si(threshold,threshold,-40);
    fmpz_t center;fmpz_init(center);
    char word[144];unsigned long radius,denom;unsigned long positive=0,negative=0;
    int n;
    while ((n=scanf("%143s %lu %lu",word,&radius,&denom))==3) {
        if(fmpz_set_str(center,word,10)!=0||fmpz_sgn(center)<=0||!denom||!radius)return 2;
        acb_set_fmpz(t,center);
        arb_set_ui(error,radius);
        arb_add_error(acb_realref(t),error);
        acb_mul_2exp_si(t,t,-BITS);acb_div_ui(t,t,denom,PREC);
        acb_dirichlet_hardy_z(z,t,group,chi,1,PREC);
        if(arb_gt(acb_realref(z),threshold))++positive;
        else {
            arb_neg(acb_realref(z),acb_realref(z));
            if(!arb_gt(acb_realref(z),threshold))return 1;
            ++negative;
        }
    }
    if(n!=EOF)return 2;
    printf("%lu %lu\n",positive,negative);
    fmpz_clear(center);arb_clear(error);arb_clear(threshold);
    acb_clear(t);acb_clear(z);dirichlet_char_clear(chi);dirichlet_group_clear(group);
    return 0;
}
