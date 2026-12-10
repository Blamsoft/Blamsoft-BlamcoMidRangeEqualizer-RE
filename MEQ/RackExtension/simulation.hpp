class simulation_t {
private:
    // data
    float w[47];
	float w_prev[47];
public:
    // **** Elements ****
    float R4;
    float R11;
    float R1;
    float L1;
    float R2;
    float R3;
    float R5;
    float R8;
    float R6;
    float L3;
    float R9;
    float R10;
    float L2;
    float C1;
    float C2;
    float R7;
    float C3;
    // functions
	float tick(int system_sample_rate, float input);
	void step(float *w, float *w_prev, float T, float input);
	simulation_t(void);
};
