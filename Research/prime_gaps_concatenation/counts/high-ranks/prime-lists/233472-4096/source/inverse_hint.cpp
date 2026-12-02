#include <gmpxx.h>
#include <iostream>
#include <string>

int main() {
    std::string first, second;
    if (!(std::cin >> first >> second)) return 1;
    const mpz_class divisor(first, 16), product(second, 16);
    mpz_class inverse;
    if (!mpz_invert(inverse.get_mpz_t(), divisor.get_mpz_t(), product.get_mpz_t())) return 2;
    std::cout << inverse.get_str(16) << '\n';
}
