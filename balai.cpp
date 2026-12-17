#include "balai.h"

extern "C" BALAI_API double skaiciuotiBala(
    double ndRezultatas, int egzaminas) {

    return 0.4 * ndRezultatas + 0.6 * egzaminas;
}