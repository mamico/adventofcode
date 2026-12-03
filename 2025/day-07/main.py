import sys


def main():
    lines = open(sys.argv[1]).readlines()
    pos = lines[0].index("S")

    part1 = 0
    p = {pos}
    for line in lines:
        n = set()
        for i, c in enumerate(line):
            if c == "^" and i in p:
                part1 += 1
                p.remove(i)
                if i > 0:
                    n.add(i - 1)
                if i < len(line) - 1:
                    n.add(i + 1)
        p = p.union(n)
    print(f"PART1 {part1}")

    part2 = timelines(pos, lines[1:], {})
    print(f"PART2 {part2}")


def timelines(p, lines, cache):
    key = (p, len(lines))
    if key in cache:
        return cache[key]
    if p < 0 or p >= len(lines[0]):
        return 0
    if len(lines) == 1:
        return 1
    if lines[0][p] == "^":
        result = timelines(p - 1, lines[1:], cache) + timelines(p + 1, lines[1:], cache)
    else:
        result = timelines(p, lines[1:], cache)
    cache[key] = result
    return result


if __name__ == "__main__":
    main()
