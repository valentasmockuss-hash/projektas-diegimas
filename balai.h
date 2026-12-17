#ifndef BALAI_H
#define BALAI_H

#ifdef _WIN32
    #ifdef BALAI_KURIAMA
        #define BALAI_API __declspec(dllexport)
    #else
        #define BALAI_API __declspec(dllimport)
    #endif
#else
    #define BALAI_API
#endif

extern "C" BALAI_API double skaiciuotiBala(
    double ndRezultatas, int egzaminas);

#endif