#!/bin/bash

<< important

for arithmetic works or expansion, we should use double brackets (()). bash treats everything as string. so we need to tell it is digits or maths by (()).

important

num=0

while [[ $num -le 10 ]]
do
	echo $num
	num=$((num+1))

done
