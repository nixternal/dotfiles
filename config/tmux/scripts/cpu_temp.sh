#!/usr/bin/env bash
for h in /sys/class/hwmon/hwmon*; do
  [[ $(<"$h/name") == k10temp ]] || continue
  for f in temp3_input temp1_input; do
    if [[ -r $h/$f ]]; then
      printf '%d°C\n' $(( $(<"$h/$f") / 1000 ))
      exit 0
    fi
  done
done
echo "N/A"
