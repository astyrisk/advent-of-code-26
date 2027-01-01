#include <stdio.h>
#include <string.h>

#define MAXN 1000001
#define MIN(a, b) ((a) < (b) ? (a) : (b))

char input[MAXN];
size_t z[MAXN];

/*
 * NAIVE O(n²) worst case.
 */
void solve_naive(size_t len) {
    size_t prefix_len = 1;
    int first = 1;

    while (prefix_len <= len) {
        char current_prefix[MAXN];
        char window[MAXN];

        memcpy(current_prefix, input, prefix_len);
        current_prefix[prefix_len] = '\0';

        int valid = 1;
        size_t i = prefix_len;

        while (i < len) {
            size_t window_end = MIN(i + prefix_len, len);
            size_t window_len = window_end - i;
            memcpy(window, input + i, window_len);
            window[window_len] = '\0';

            if (strncmp(current_prefix, window, window_len) != 0) {
                valid = 0;
                break;
            }

            i += prefix_len;
        }

        if (valid) {
            if (!first) printf(" ");
            printf("%zu", prefix_len);
            first = 0;
        }

        prefix_len += 1;
    }
}

/*
 * we build the z arr, o(n)
 */

void zalgorithm(size_t len) {
  size_t x = 0;
  size_t y = 0;
  if (len > 0) z[0] = len;

  for(int i = 1; i < len; i++) {
    z[i] = (y < i) ? 0 : MIN(y - i + 1, z[i - x]);

    while (i + z[i] < len && input[z[i]] == input[i+z[i]]) {
      z[i] += 1;
    }

    if (z[i] > 0 && i + z[i] - 1 > y) {
      x = i;
      y = i + z[i] - 1;
    }
  }


  for(size_t p = 1; p < len; p++) {
    if (p + z[p] == len) {
      printf("%zu ", p);
    }
  }

  printf("%zu", len);
}

int main() {
    scanf("%s", input);
    size_t len = strlen(input);

    // solve_naive(len);

    // printf("\n");

    zalgorithm(len);
    // printf("\n");

    return 0;
}
