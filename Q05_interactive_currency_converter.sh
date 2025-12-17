#!/bin/bash

#-------------------------------------------------------------------
# Name: Q05_interactive_currency_converter.sh
# Purpose: Interactive currency converter using live exchange rates
# Author: Ritik Madan
#-------------------------------------------------------------------

set -euo pipefail

BASE_CURRENCY="INR"
TARGET_CURRENCY="USD"

echo "===Interactive Currency convertor==="
echo "Base Currency: $BASE_CURRENCY"
echo "Target Currency: $TARGET_CURRENCY"
echo "Type 'exit' to quit"


while true; do
   read -p "Enter amount in ${BASE_CURRENCY}:" AMOUNT

   #exit condition
   if [[ "$AMOUNT" == "exit" ]]; then
      echo "exiting currency convertor"
      break
   fi

   #input validation
   if [[ -z "$AMOUNT" || ! $AMOUNT =~ ^[0-9]+(\.[0-9]+)?$ ]]; then
      echo "INvalid amount. PLease enter numeric value"
      continue
   fi

   RESPONSE=$(curl -s "https://api.frankfurter.app/latest?amount=${AMOUNT}&from=${BASE_CURRENCY}&to=${TARGET_CURRENCY}")

   RATE=$(echo "$RESPONSE" | grep -o '"USD":[0-9.]*' | cut -d':' -f2)
   #{"amount":53800.0,"base":"INR","date":"2025-12-16","rates":{"USD":591.72}}


   if [[ -z "$RATE" ]]; then
      echo "Failed to convert or fetch"
      continue
   fi

   echo "${AMOUNT} ${BASE_CURRENCY} = ${RATE} ${TARGET_CURRENCY}"
   echo

done




  
