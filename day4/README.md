# Day 4

This one reduces to finding periods in a string, with `?` acting as a wildcard.
I hadn't solved anything like it before, so I'm working through CSES 1733 first:
https://cses.fi/problemset/task/1733/

## Approaches

- [x] **Residue classes** (`main.zig`) — for a candidate period `k`, check that
  every residue class mod `k` contains only matching non-`?` characters. Start
  `k` at the number of distinct characters.
- [ ] **KMP** — TODO
- [ ] **Z-array** — TODO

## Files

- `main.zig` — current solution
- `input.txt` — puzzle input
- `cses-1733/` — my practice solutions for the CSES problem (`1733.c`, `1733.zig`)
