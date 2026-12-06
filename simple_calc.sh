#!/bin/bash

read -p "Enter first number: " num1
read -p "Enter operator (+, -, *, /): " op
read -p "Enter second number: " num2

if [ "$op" = "+" ]; then
  answer=$((num1 + num2))
elif [ "$op" = "-" ]; then
  answer=$((num1 - num2))
elif [ "$op" = "*" ]; then
  answer=$((num1 * num2))
elif [ "$op" = "/" ]; then
  if [ "$num2" -eq 0 ]; then
    echo "Error: cannot divide by zero"
    exit 1
  fi
  answer=$((num1 / num2))
else
  echo "Invalid operator. Use +, -, *, or /"
  exit 1
fi

echo "Answer: $answer"
