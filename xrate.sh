#!/bin/bash

echo "Xrate | Convert currencies with latest exchange rates" 

baseCurrency=""
currencyInput=""
while test -z $baseCurrency; do 
    read -p "Convert from USD (1) or Euro (2): " currencyInput

    if test $currencyInput -eq 1; then
        baseCurrency="USD"
    elif test $currencyInput -eq 2; then
        baseCurrency="EUR"
    else
        echo "Invalid input"    
    fi
done;

rates=$(curl -sL https://api.frankfurter.dev/v1/latest?base=$baseCurrency)
echo "$rates"