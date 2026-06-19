#!/bin/bash

# Simple Interest Calculator

echo "----------------------------------------"
echo "       Simple Interest Calculator       "
echo "----------------------------------------"

# Take user input for principal, rate of interest, and time period
read -p "Enter the Principal amount: " principal
read -p "Enter the annual Rate of interest (in %): " rate
read -p "Enter the Time period (in years): " time

# Calculate simple interest
# Bash only handles integer math by default. Using 'bc' allows decimal accuracy if needed, 
# but a standard arithmetic expansion works perfectly for basic calculation:
interest=$(echo "scale=2; ($principal * $rate * $time) / 100" | bc 2>/dev/null || echo $(( (principal * rate * time) / 100 )))

echo "----------------------------------------"
echo "Calculated Simple Interest: $interest"
echo "----------------------------------------"
