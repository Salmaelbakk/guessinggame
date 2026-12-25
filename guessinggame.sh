
#!/bin/bash

# Function to count files
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

# Function to check the guess
check_guess() {
    if (( guess < number_of_files )); then
        echo "Your guess is too low. Try again!"
        return 1
    elif (( guess > number_of_files )); then
        echo "Your guess is too high. Try again!"
        return 1
    else
        echo "Congratulations! You guessed correctly!"
        return 0
    fi
}

# Count files in current directory
number_of_files=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

# Repeat until the correct answer
while true; do
    read -r -p "Enter your guess: " guess

    if [[ ! "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid positive number."
    else
        if check_guess; then
            break
        fi
    fi
done
