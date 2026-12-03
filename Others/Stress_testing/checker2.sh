#!/bin/bash
set -e
g++ gen.cpp -o gen
g++ code.cpp -o code
g++ brute.cpp -o brute
for ((i = 1; ; ++i)); do
    ./gen $i > in
    ./code < in > out1
    ./brute < in > out2
    if diff -Z out1 out2 > /dev/null; then
        echo "Passed on TestCase: " $i
    else
        echo "WA on the following test:"
        cat in
        
        echo -e "\nYour Answer is:"
        cat out1

        echo -e "\nCorrect answer is:"
        cat out2
        break
    fi
done
