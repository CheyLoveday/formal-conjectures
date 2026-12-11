"""Match the published recurrence to the upper half of the direct Pell trace."""
from math import isqrt
import json

from check_composite import q


def check():
    squares = []
    count = 0
    for seed in range(3,202,2):
        previous, current = 1, 2*seed-1
        for index in range(2,76):
            previous, current = current, 2*seed*current-previous
            degree = 2*index+1
            assert current == q(degree,seed)
            if isqrt(current)**2 == current:
                squares.append([seed,index,degree,current])
            count += 1
    assert squares == [[3,3,7,169]] and q(3,41) == 81
    return {"matched_source_coordinates":count,"odd_seeds":[3,201],
            "published_subscripts":[2,75],"squares_seed_subscript_degree_value":squares,
            "degree_three_boundary":{"seed":41,"square":81}}


if __name__ == "__main__":
    print(json.dumps(check(),indent=2))
