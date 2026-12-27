#!/bin/bash

function create_file(){
	mkdir testfile

}

if ! create_file;
then
	echo "The file already exists!!"
	exit 1
fi

echo "Your file is created"
