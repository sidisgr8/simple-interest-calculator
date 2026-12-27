#!/usr/bin/env bash
set -eu
values=()
for prompt in "Principal" "Annual interest rate (%)" "Time in years"; do
  printf '%s: ' "$prompt" >&2
  read -r value || exit 1
  [[ $value =~ ^[0-9]+([.][0-9]+)?$ ]] || { echo 'Enter a nonnegative number.' >&2; exit 1; }
  values+=("$value")
done
LC_ALL=C awk -v p="${values[0]}" -v r="${values[1]}" -v t="${values[2]}" 'BEGIN {printf "Simple interest: %.2f\n", p*r*t/100}'
