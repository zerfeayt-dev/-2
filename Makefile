CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17 -Isrc

.PHONY: all clean

all: calc_app

calc_app: main.o libcalculator.a
	$(CXX) main.o -L. -lcalculator -o $@

libcalculator.a: calculator.o
	ar rcs $@ $^

%.o: src/%.cpp src/calculator.h
	$(CXX) $(CXXFLAGS) -c $< -o $@

clean:
	rm -f *.o *.a calc_app
