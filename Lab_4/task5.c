#include <stdio.h>

int main() {
    int n;
    int count = 0;

    printf("Enter N: ");
    scanf("%d", &n);

    for (int i = 1; i <= n; i++) {
        if (i % 5 != 0 && i % 11 != 0) {
            count++;
        }
    }

    printf("%d\n", count);

    return 0;
}
