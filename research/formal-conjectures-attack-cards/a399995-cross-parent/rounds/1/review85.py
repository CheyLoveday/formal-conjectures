"""Check the fourth pair against the literal recurrence and both predecessor labels."""
from itertools import combinations


def main():
    a = [0]
    while len(a) < 108:
        a.append(sum(x + y == a[-1] for x, y in combinations(a, 2)))
    assert a[-3:] == [83, 67, 85] and 85 not in a[:-1]
    witnesses = [(4, 106, 67), (5, 106, 67), (31, 97, 67), (23, 107, 83)]
    for i, j, parent in witnesses:
        assert 1 <= i < j < 108 and a[i-1] + a[j-1] == 85
        assert parent in [a[i-2], a[j-2]]
    assert len({(i, j) for i, j, _ in witnesses}) == 4
    print("85: four earlier positive position pairs from rows 67 and 83")


if __name__ == "__main__":
    main()
