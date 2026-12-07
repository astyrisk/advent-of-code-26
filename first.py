from collections import Counter
import math

with open("input1.txt", encoding="utf-8") as file:
    text = file.read()

    arr = text.split('\n')
    d = Counter(arr)
    mc = d.most_common(3)

    res = [int(x[0]) for x in mc]

    print(math.prod(res))
