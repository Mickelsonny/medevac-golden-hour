double flightMin(double x1,double y1,double x2,double y2)
{/*ALCODESTART::1798774492472*/
double mode = Math.hypot(x2 - x1, y2 - y1) / (152.0 / 60);
if (mode == 0 || !variability) return mode;
return Math.max(0, triangular(mode - 5, mode + 5, mode));
/*ALCODEEND*/}

double hospitalX()
{/*ALCODESTART::1798774642085*/
return forwardOpen ? 19 : 0;
/*ALCODEEND*/}

int pickUrgency()
{/*ALCODESTART::1798850488109*/
double u = uniform(0, 7);
return u < 1 ? 3 : (u < 3 ? 2 : 1);
/*ALCODEEND*/}

