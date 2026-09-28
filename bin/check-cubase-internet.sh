#!/usr/bin/env bash
set -u
hosts=(signin.steinberg.net account.steinberg.net github.com archive.ubuntu.com)
fail=0
for h in "${hosts[@]}"; do
  ip=$(getent ahostsv4 "$h" 2>/dev/null | awk 'NR==1{print $1}')
  [[ -n "$ip" ]] || { echo "DNS_FAIL $h"; fail=1; continue; }
  timeout 4 bash -c "</dev/tcp/$ip/443" >/dev/null 2>&1 && echo "TCP_PASS $h $ip" || { echo "TCP_FAIL $h $ip"; fail=1; }
done
[[ $fail -eq 0 ]] && echo CUBASE_INTERNET=PASS || { echo CUBASE_INTERNET=FAIL; exit 1; }
