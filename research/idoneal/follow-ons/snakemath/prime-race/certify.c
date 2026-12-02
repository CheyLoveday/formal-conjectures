/* Certify dyadic beta-zero brackets and finite spectral exclusions with FLINT. */
#include <flint/acb.h>
#include <flint/arb.h>
#include <flint/acb_dirichlet.h>
#include <flint/dirichlet.h>
#include <flint/flint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

enum { PREC = 96, SCALE_BITS = 42, CAPACITY = 8192 };
static dirichlet_group_t group;
static dirichlet_char_t character;
#include "count.h"

/* Sign of the real Hardy Z function on the real ball (mid +- radius)/2^42. */
static int hardy_sign(long mid, long radius) {
    acb_t t, z;
    acb_init(t);
    acb_init(z);
    arb_set_si(acb_realref(t), mid);
    if (radius > 0) {
        arb_t error;
        arb_init(error);
        arb_set_si(error, radius);
        arb_add_error(acb_realref(t), error);
        arb_clear(error);
    }
    arb_mul_2exp_si(acb_realref(t), acb_realref(t), -SCALE_BITS);
    acb_dirichlet_hardy_z(z, t, group, character, 1, PREC);
    int sign = arb_is_positive(acb_realref(z)) - arb_is_negative(acb_realref(z));
    acb_clear(z);
    acb_clear(t);
    return sign;
}

/* Test log(4/pi)-Euler+2*beta'(1)/beta(1) < 0.15557. */
static int baseline(void) {
    acb_t s;
    acb_init(s);
    acb_one(s);
    acb_ptr jet = _acb_vec_init(2);
    acb_dirichlet_l_jet(jet, s, group, character, 0, 2, PREC);
    arb_t b, t, upper;
    arb_init(b);
    arb_init(t);
    arb_init(upper);
    arb_div(b, acb_realref(jet+1), acb_realref(jet), PREC);
    arb_mul_2exp_si(b, b, 1);
    arb_const_euler(t, PREC);
    arb_sub(b, b, t, PREC);
    arb_const_pi(t, PREC);
    arb_ui_div(t, 4, t, PREC);
    arb_log(t, t, PREC);
    arb_add(b, b, t, PREC);
    arb_set_ui(upper, 15557);
    arb_div_ui(upper, upper, 100000, PREC);
    int ok = arb_lt(b, upper);
    arb_clear(upper);
    arb_clear(t);
    arb_clear(b);
    _acb_vec_clear(jet, 2);
    acb_clear(s);
    return ok;
}

/* Refine an approximate input in units 2^-42. The separate verification
   pass checks the sign on both sides and never trusts the Newton iterate. */
static long refine_mid(long coarse) {
    acb_t t, correction;
    acb_init(t);
    acb_init(correction);
    acb_ptr jet = _acb_vec_init(2);
    acb_set_si(t, coarse);
    acb_mul_2exp_si(t, t, -SCALE_BITS);
    acb_dirichlet_hardy_z(jet, t, group, character, 2, PREC);
    acb_div(correction, jet, jet+1, PREC);
    acb_sub(t, t, correction, PREC);
    acb_mul_2exp_si(t, t, SCALE_BITS);
    long refined = arf_get_si(arb_midref(acb_realref(t)), ARF_RND_NEAR);
    _acb_vec_clear(jet, 2);
    acb_clear(correction);
    acb_clear(t);
    return refined;
}

int main(int argc, char **argv) {
    int census = argc == 2 && strcmp(argv[1], "--census") == 0;
    int refine = argc == 2 && strcmp(argv[1], "--refine") == 0;
    if (argc != 1 && !census && !refine) return 1;
    long height = (census || refine) ? 3000 : 300;
    long mid[CAPACITY], value;
    size_t count = 0;
    while (scanf("%ld", &value) == 1) {
        if (count == CAPACITY || value < 2 || value+1 >= (height << SCALE_BITS) ||
                (count && value <= mid[count-1]+2)) {
            fprintf(stderr, "Invalid bracket at row %zu\n", count+1);
            return 1;
        }
        mid[count++] = value;
    }
    if (!feof(stdin) || count == 0) return 1;
    dirichlet_group_init(group, 4);
    dirichlet_char_init(character, group);
    dirichlet_char_log(character, group, 3);
    if (refine) {
        for (size_t i = 0; i < count; ++i) printf("%ld\n", refine_mid(mid[i]));
        return 0;
    }
    if (!baseline()) {
        fprintf(stderr, "Baseline enclosure failed\n");
        return 1;
    }
    if (census && !certify_count(height, count)) return 1;
    for (size_t i = 0; i < count; ++i) {
        if (hardy_sign(mid[i]-1, 0) * hardy_sign(mid[i]+1, 0) != -1) {
            fprintf(stderr, "No bracketed sign change at row %zu\n", i+1);
            return 1;
        }
    }
    for (size_t i = 0; !census && i < count; ++i) {
        for (size_t j = i; j < count; ++j) {
            if (!hardy_sign(mid[i]+mid[j], 2) ||
                    (i != j && !hardy_sign(mid[j]-mid[i], 2))) {
                fprintf(stderr, "Unresolved pair at rows %zu and %zu\n", i+1, j+1);
                return 1;
            }
        }
    }
    if (census) {
        printf("FLINT %s: certified all %zu positive beta-zero brackets below "
               "height %ld; baseline < 0.15557.\n", flint_version, count, height);
    } else {
        printf("FLINT %s: %zu disjoint beta-zero brackets, %zu signed positive "
               "pair-frequency exclusions, baseline < 0.15557.\n",
               flint_version, count, count*count);
    }
    dirichlet_char_clear(character);
    dirichlet_group_clear(group);
    flint_cleanup();
    return 0;
}
