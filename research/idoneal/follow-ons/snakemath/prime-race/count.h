/* Verify the all-positive-zeros count to height H by unwrapped argument. */
static int certify_count(long height, size_t expected) {
    acb_t t, prev, next, box, ratio, theta;
    acb_init(t); acb_init(prev); acb_init(next);
    acb_init(box); acb_init(ratio); acb_init(theta);
    arb_t angle, total, pi, tolerance;
    arb_init(angle); arb_init(total); arb_init(pi); arb_init(tolerance);
    arb_const_pi(pi, PREC);
    arb_set_si(acb_imagref(t), height);
    arb_set_si(acb_realref(t), 2);
    acb_dirichlet_l(prev, t, group, character, PREC);
    acb_arg(total, prev, PREC);

    /* The real part runs from 2 down to 1/2 over a dyadic partition.
       Each PL interval must map to an open half-plane avoiding zero. */
    const int depth = 12;
    const int den = 1 << depth;
    for (int j = 2*den; j > den/2; --j) {
        arb_set_si(acb_realref(t), 2*j-1);
        arb_mul_2exp_si(acb_realref(t), acb_realref(t), -depth-1);
        arb_add_error_2exp_si(acb_realref(t), -depth-1);
        acb_dirichlet_l(box, t, group, character, PREC);
        if (!arb_is_nonzero(acb_realref(box)) && !arb_is_nonzero(acb_imagref(box))) {
            fprintf(stderr, "Cannot certify top segment near %d/%d\n", j, den);
            return 0;
        }
        arb_set_si(acb_realref(t), j-1);
        arb_mul_2exp_si(acb_realref(t), acb_realref(t), -depth);
        acb_dirichlet_l(next, t, group, character, PREC);
        acb_div(ratio, next, prev, PREC);
        acb_arg(angle, ratio, PREC);
        arb_add(total, total, angle, PREC);
        acb_swap(prev, next);
    }
    acb_set_si(t, height);
    acb_dirichlet_hardy_theta(theta, t, group, character, 1, PREC);
    arb_add(total, total, acb_realref(theta), PREC);
    arb_div(total, total, pi, PREC);
    arb_sub_ui(total, total, expected, PREC);
    arb_abs(total, total);
    arb_one(tolerance);
    arb_mul_2exp_si(tolerance, tolerance, -2);
    int ok = arb_lt(total, tolerance);
    if (!ok) {
        fprintf(stderr, "Zero count differs from the proposed count by ");
        arb_fprintn(stderr, total, 12, 0);
        fputc('\n', stderr);
    }
    arb_clear(tolerance); arb_clear(pi); arb_clear(total); arb_clear(angle);
    acb_clear(theta); acb_clear(ratio); acb_clear(box);
    acb_clear(next); acb_clear(prev); acb_clear(t);
    return ok;
}
