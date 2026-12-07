#!/bin/bash

AGE=$1

if [ $AGE -lt 13 ]; then
	echo "Child"
elif [ $AGE -lt 20 ]; then
	echo "Teenager"
elif [ $AGE -lt 60 ]; then
	echo "Adult"
else
	echo "Senior"
fi
