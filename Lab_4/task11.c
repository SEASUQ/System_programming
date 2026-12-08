#include <stdio.h>

int main() {
    int n;
    int vote;
    int count = 0;

    scanf("%d", &n);

    for (int i = 0; i < n; i++) {
        scanf("%d", &vote);

        if (vote == 1) {
            count++;
        }
    }

    if (count > n / 2) {
        printf("YES\n");
    } else {
        printf("NO\n");
    }

    return 0;
}
