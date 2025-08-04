#!/bin/bash

read -p "Enter a number : " number

if [ $number -lt 2 ]; then
	echo "$number is not a prime number."
	exit 1

fi 

if [ $((number % 2)) -eq 0 ] && [ $number -ne 2 ]; then
	echo "$number is not a prime number."
	exit 1

fi

limit=$(echo "sqrt($number)" | bc)

for ((i=3; i<=limit; i+= 2)); do
	if [ $((number % i)) -eq 0 ]; then
		echo "$number is not a prime number."
		exit 1
	fi
done

echo "$number is a prime number."
