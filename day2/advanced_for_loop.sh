#!/bin/bash

<< comment

about this program

playing with arguments and loop.

$1 is folder name
$2 is starting index
$3 is ending index

comment

for ((i=$2; i<=$3; i++))
do
	mkdir "$1$i"

done
