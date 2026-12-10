#include <math.h>
//#include <stdio.h>
#include "simulation.hpp"
#include "step.h"
#include "init.h"

simulation_t::simulation_t(void) {
    // initialization
	for (int i = 0; i < 47; i++) {
        w[i] = w_init[i];
        w_prev[i] = w_init[i];
    }
    R4 = 1e3;
    R11 = 305;
    R1 = 1.25e3;
    L1 = 280e-3;
    R2 = 1.25e3;
    R3 = 510;
    R5 = 5e3;
    R8 = 12.5e3;
    R6 = 5e3;
    L3 = 477e-3;
    R9 = 12.5e3;
    R10 = 270;
    L2 = 34e-3;
    C1 = 470e-9;
    C2 = 68e-9;
    R7 = 3.38e3;
    C3 = 8.2e-9;
}

float simulation_t::tick(int system_sample_rate, float input) {
    float T = 1.0/system_sample_rate;

    for (int i = 0; i < 2; i++) {
        step(w, w_prev, T, input);
    }
    for (int i = 0; i < 47; i++) {
        w_prev[i] = w[i];
    }
    float output = w[27];
    
    //for (int i = 0; i < 47; i++) {
    //    printf("%.2f, ", w[i]);
    //}
    //printf("\n");
    //printf("Input: %.4f, Output: %.4f\n", input, output);
    return 14.64*output;
}
