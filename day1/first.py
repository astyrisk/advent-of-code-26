from collections import Counter
from pathlib import Path
import math

input_path = Path(__file__).with_name("input1.txt")

with open(input_path, encoding="utf-8") as file:
    text = file.read()

    arr = text.split('\n')
    d = Counter(arr)
    mc = d.most_common(3)

    res = [int(x[0]) for x in mc]

    print(math.prod(res))
