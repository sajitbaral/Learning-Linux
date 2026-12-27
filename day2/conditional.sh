#!/bin/bash

read -p "Enter the number: " n

if [[ $n==1 ]];
then
	echo "Number is the smallest"

elif [[ $n -ge 2 ]];
then 
	echo "Number is greater than 1"

else
	echo "You entered 0, it is not allowed!!"

fi
