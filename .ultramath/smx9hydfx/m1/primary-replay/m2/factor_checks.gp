/* Independent PARI/GP factorization checks for check_bridge.py. */
require(cond, msg) = { if(!cond, error(msg)); }
check(n, expected) = {
  my(f = factor(n), rebuilt = 1);
  for(i = 1, matsize(f)[1],
    require(isprime(f[i,1]), "composite factor");
    rebuilt *= f[i,1]^f[i,2]);
  require(rebuilt == n, "factor reconstruction failed");
  require(f == expected, "unexpected factorization");
  print(n, " = ", f);
}

a = 372430133805601;
b = 467218371597120;
c = 839648505402721;
require(a + b == c, "abc identity");
require(gcd(a,b) == 1, "gcd");
check(a, Mat([23,4; 191,4]));
check(b, Mat([2,6; 3,2; 5,1; 11,1; 13,1; 17,6; 47,1]));
check(c, Mat([7,4; 769,4]));

require(10000 + 800000 == 810000, "scaled identity");
require(gcd(10000,800000) == 10000, "scaled gcd");
check(10000, Mat([2,4; 5,4]));
check(800000, Mat([2,8; 5,5]));
check(810000, Mat([2,4; 3,4; 5,4]));

require(16 + 81 == 97, "sum control");
check(16, Mat([2,4]));
check(81, Mat([3,4]));
check(97, Mat([97,1]));
print("PARI_INDEPENDENT_FACTOR_CHECKS_PASSED");
quit
