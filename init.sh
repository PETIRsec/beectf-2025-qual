#!/bin/bash

### Define dynamic values
ip_chall=""
url_ctfd=""
access_token=""
username_admin_ctfd=""
password_admin_ctfd=""
initial_point=""
decay_point=""

flag_format=""

### Example data
# url_ctfd="http://47.129.222.162:8000/"
# access_token="ctfd_349935d794350625e5dea"
# username_admin_ctfd="admin"
# password_admin_ctfd="password123"
# initial_point="1000"
# decay_point="30"
# flag_format="FLAG{*}"

# List of files to process
FILES=(".ctf/config" "README.md" "Template-Challenge/challenge.yml")

find . -name "challenge.yml" -type f | while read -r file; do
    if [[ ! "$file" == *"Template-Challenge"* ]]; then
        sed -i "s|{initial_point}|$initial_point|g" "$file"
        sed -i "s|{decay_point}|$decay_point|g" "$file"
        sed -i "s|{ip_chall}|$ip_chall|g" "$file"
    fi
done

# Replace placeholders in each file
for FILE in "${FILES[@]}"; do
    if [ -f "$FILE" ]; then
        echo "Processing $FILE..."
        sed -i "s|{url_ctfd}|$url_ctfd|g" "$FILE"
        sed -i "s|{access_token}|$access_token|g" "$FILE"
        sed -i "s|{username_admin_ctfd}|$username_admin_ctfd|g" "$FILE"
        sed -i "s|{password_admin_ctfd}|$password_admin_ctfd|g" "$FILE"
        sed -i "s|{initial_point}|$initial_point|g" "$FILE"
        sed -i "s|{decay_point}|$decay_point|g" "$FILE"
        sed -i "s|{flag_format}|$flag_format|g" "$FILE"
        sed -i "s|{ip_chall}|$ip_chall|g" "$FILE"
    else
        echo "File $FILE not found, skipping..."
    fi
done
