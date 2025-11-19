#!/usr/bin/env bash

test_case() {
    local input="$1"
    local expected="$2"

    output=$( python3  eval.py "$input")

    if [[ "$output" == "$expected" ]]; then
        echo "[OK] $input → $output"
    else
        echo "[FAIL] $input → $output (expected $expected)"
        return 1
    fi
}


CatImages="./data/PetImages/Cat"
DogImages="./data/PetImages/Dog"

for img in "$CatImages"/*.{jpg,jpeg,png,gif,webp}; do
    [[ -e "$img" ]] || continue
    test_case "$img" "Cat"
done

for img in "$DogImages"/*.{jpg,jpeg,png,gif,webp}; do
    [[ -e "$img" ]] || continue
    test_case "$img" "Dog"
done