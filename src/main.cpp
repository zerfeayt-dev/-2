#include <iostream>
#include "calculator.h"

int main()
{
    Calculator calc;
    std::cout << "2 + 3 = " << calc.Add(2, 3) << std::endl;
    std::cout << "7 - 4 = " << calc.Sub(7, 4) << std::endl;
    return 0;
}
