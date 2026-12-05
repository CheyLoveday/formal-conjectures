/* Refine proposed beta-zero centers, then certify the endpoints and enclosure. */
#include <flint/acb.h>
#include <flint/arb.h>
#include <flint/fmpz.h>
#include <flint/dirichlet.h>
#include <flint/acb_dirichlet.h>
#include <stdio.h>
#include <stdlib.h>

#ifndef BRACKET_BITS
#define BRACKET_BITS 1152
#endif
#ifndef BRACKET_COUNT
#define BRACKET_COUNT 32
#endif
enum { BITS = BRACKET_BITS, PREC = BITS + 112, SEEDS = BRACKET_COUNT };
static dirichlet_group_t group;
static dirichlet_char_t chi;

static int endpoint_sign(const fmpz_t center, int side) {
    acb_t t, z;
    acb_init(t); acb_init(z);
    acb_set_fmpz(t, center);
    acb_add_si(t, t, side, PREC);
    acb_mul_2exp_si(t, t, -BITS);
    acb_dirichlet_hardy_z(z, t, group, chi, 1, PREC);
    int result = arb_is_positive(acb_realref(z)) - arb_is_negative(acb_realref(z));
    acb_clear(t); acb_clear(z);
    return result;
}

int main(void) {
    dirichlet_group_init(group, 4); dirichlet_char_init(chi, group);
    dirichlet_char_log(chi, group, 3);
    acb_t t, delta;
    acb_init(t); acb_init(delta);
    acb_ptr jet = _acb_vec_init(2);
    fmpz_t center, distance;
    fmpz_init(center); fmpz_init(distance);
    long seed;
    for (int j = 0; j < SEEDS; ++j) {
        if (scanf("%ld", &seed) != 1 || seed <= 0) return 2;
        acb_set_si(t, seed); acb_mul_2exp_si(t, t, -42);
        for (long prec = 100; ; prec = FLINT_MIN(2*prec, PREC)) {
            acb_dirichlet_hardy_z(jet, t, group, chi, 2, prec);
            acb_div(delta, jet, jet+1, prec);
            acb_sub(t, t, delta, prec);
            if (!acb_is_finite(t)) return 3;
            arb_get_mid_arb(acb_realref(t), acb_realref(t));
            arb_zero(acb_imagref(t));
            if (prec == PREC) break;
        }
        acb_mul_2exp_si(t, t, BITS);
        arf_get_fmpz(center, arb_midref(acb_realref(t)), ARF_RND_NEAR);
        fmpz_set_si(distance, seed); fmpz_mul_2exp(distance, distance, BITS-42);
        fmpz_sub(distance, distance, center); fmpz_abs(distance, distance);
        fmpz_add_ui(distance, distance, 1);
        fmpz_t radius;
        fmpz_init_set_ui(radius, 1); fmpz_mul_2exp(radius, radius, BITS-42);
        if (fmpz_cmp(distance,radius)>0) return 4;
        fmpz_clear(radius);
        if (endpoint_sign(center,-1)*endpoint_sign(center,1) != -1) return 5;
        fmpz_print(center); putchar('\n'); fflush(stdout);
    }
    fmpz_clear(distance); fmpz_clear(center); acb_clear(t); acb_clear(delta);
    _acb_vec_clear(jet,2); dirichlet_char_clear(chi); dirichlet_group_clear(group);
    return 0;
}
