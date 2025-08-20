file_count=$(ls -1 | wc -l)

echo "Welcome to the guessing game!"
echo "Try to guess how many files are in the current directory."

user_guess=0

while [[ $user_guess -ne $file_count ]]; do
    read -p "Your guess: " user_guess
    
    if [[ $user_guess -lt $file_count ]]; then
        echo "Too low. Try again."
    elif [[ $user_guess -gt $file_count ]]; then
        echo "Too high. Try again."
    fi
done

echo "Congratulations! There are $file_count files."

