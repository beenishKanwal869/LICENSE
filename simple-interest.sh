#!/bin/bash
# simple-interest.sh
# Calculates simple interest: SI = (P * R * T) / 100

# Returns success if the argument is a non-negative number (integer or decimal)
is_number() {
  [[ "$1" =~ ^[0-9]+([.][0-9]+)?$ ]]
}

echo "=== Simple Interest Calculator ==="

read -p "Enter principal amount: " principal
read -p "Enter rate of interest (% per year): " rate
read -p "Enter time period (years): " time

for value in "$principal" "$rate" "$time"; do
  if ! is_number "$value"; then
    echo "Error: please enter valid non-negative numbers only."
    exit 1
  fi
done

interest=$(awk "BEGIN { printf \"%.2f\", ($principal * $rate * $time) / 100 }")
total=$(awk "BEGIN { printf \"%.2f\", $principal + $interest }")

echo "-----------------------------------"
echo "Principal      : $principal"
echo "Rate           : $rate %"
echo "Time           : $time years"
echo "Simple interest: $interest"
echo "Total amount   : $total"
