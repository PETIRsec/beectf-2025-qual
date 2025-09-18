#!/bin/bash

### Define dynamic values
url_ctfd=""
access_token=""
username_admin_ctfd="BeeCTFAdmin"
password_admin_ctfd="B33CTF4dm1n12340987!#@"
initial_point="500"
decay_point="30"
flag_format="BEECTF{*}"
ip_chall="31.97.187.222"

### Example data
# url_ctfd="http://47.129.222.162:8000/"
# access_token="ctfd_349935d794350625e5dea"
# username_admin_ctfd="admin"
# password_admin_ctfd="password123"
# initial_point="1000"
# decay_point="30"
# flag_format="FLAG{*}"

# Parse command line options
mode="all"  # Default mode is to replace all variables

while getopts ":ap" opt; do
  case $opt in
    a)
      mode="all"
      ;;
    p)
      mode="partial"
      ;;
    \?)
      echo "Invalid option: -$OPTARG" >&2
      echo "Usage: $0 [-a] [-p]" >&2
      echo "  -a: Replace all template values (default)" >&2
      echo "  -p: Replace only partial template values (initial_point, decay_point, flag_format)" >&2
      exit 1
      ;;
  esac
done

# List of files to process
FILES=(".ctf/config" "README.md" "Template-Challenge/challenge.yml")

# Replace placeholders in each file
for FILE in "${FILES[@]}"; do
    if [ -f "$FILE" ]; then
        echo "Processing $FILE..."
        
        if [ "$mode" = "all" ]; then
            echo "Applying all template replacements..."
            sed -i "s|{url_ctfd}|$url_ctfd|g" "$FILE"
            sed -i "s|{access_token}|$access_token|g" "$FILE"
            sed -i "s|{username_admin_ctfd}|$username_admin_ctfd|g" "$FILE"
            sed -i "s|{password_admin_ctfd}|$password_admin_ctfd|g" "$FILE"
            sed -i "s|{initial_point}|$initial_point|g" "$FILE"
            sed -i "s|{decay_point}|$decay_point|g" "$FILE"
            sed -i "s|{flag_format}|$flag_format|g" "$FILE"
            sed -i "s|{ip_chall}|$ip_chall|g" "$FILE"
        else
            echo "Applying partial template replacements only..."
            sed -i "s|{initial_point}|$initial_point|g" "$FILE"
            sed -i "s|{decay_point}|$decay_point|g" "$FILE"
            sed -i "s|{flag_format}|$flag_format|g" "$FILE"
        fi
    else
        echo "File $FILE not found, skipping..."
    fi
done

if [ "$mode" = "all" ]; then
    echo "All template values have been applied!"
else
    echo "Partial template values have been applied!"
fi
