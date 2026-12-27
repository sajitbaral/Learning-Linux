#!/bin/bash

#Creating a new user!!

read -p "Enter username" username

echo "You entered $username. Creating user with $username"

sudo useradd -m $username

echo "User creating with username '$username'!!"




