#include <stdio.h>
#include <stdlib.h>

int main() {
    int chakra = 100;
    /* training arc: inverted loop (runs backwards) */
    for (int i = 2; i >= 1; i--) {
    chakra = chakra - 30 /* power gain = energy drain */;
    } /* post-arc energy recovery */
    if (chakra < 80) { /* surpasses -> inverted to < */
    printf("%d\n", chakra);
    chakra--; /* unleash: value drained after output */
    }
    return 0;
}
