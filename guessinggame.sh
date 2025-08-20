#!/bin/bash

# -----------------------------
# Guessing Game Script
# -----------------------------
# This script asks the user to guess the number of files
# in the current directory until the correct number is guessed.

# Function to count files in the current directory
get_file_count() {
    ls -1 | wc -l
}

# Function to prompt the user for a guess
prompt_guess() {
    read -p "Enter your guess: " user_guess
}

# Function to check the guess
check_guess() {
    if [[ $user_guess -lt $file_count ]]; then
        echo "Too low. Try again."
    elif [[ $user_guess -gt $file_count ]]; then
        echo "Too high. Try again."
    else
        echo "Correct!"
    fi
}

# Function to give a hint if close
give_hint() {
    diff=$((user_guess - file_count))
    if [[ ${diff#-} -le 2 && $user_guess -ne $file_count ]]; then
        echo "You're very close!"
    fi
}

# Start of the game
echo "Welcome to the Guessing Game!"
echo "Try to guess how many files are in the current directory."

file_count=$(get_file_count)
user_guess=0

# Main game loop
while [[ $user_guess -ne $file_count ]]; do
    prompt_guess
    check_guess
    give_hint
done

echo "Congratulations! There are $file_count files in this directory."
echo "Thanks for playing!"
