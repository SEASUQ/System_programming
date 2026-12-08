#include <stdio.h>

long long transform(int n) {
    long long result = 0;
    long long place = 10;

    while (n > 0) {
        int digit = n % 10;

        result += digit * place;

        place *= 100;
        n /= 10;
    }

    return result;
}

int main() {
    int n;

    printf("Enter n: ");
    scanf("%d", &n);

    printf("Result: %lld\n", transform(n));

    return 0;
}
