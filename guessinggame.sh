#!/usr/bin/env bash

# Count regular files directly inside the current directory, including hidden files.
count_files() {
    find . -maxdepth 1 -type f -print | wc -l | tr -d ' '
}

target=$(count_files)
guess=""
attempts=0

echo "Guessing Game"
echo "How many files are in the current directory?"

while [[ "$guess" != "$target" ]]; do
    read -r -p "Your guess: " guess
    ((attempts += 1))

    if [[ ! "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a whole number."
        guess=""
    elif (( guess < target )); then
        echo "Too low. Try again."
    elif (( guess > target )); then
        echo "Too high. Try again."
    fi
done

echo "Congratulations! You guessed the number of files correctly in $attempts attempts."
