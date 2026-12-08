
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

correct=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while true
do
    read -r -p "Your guess: " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]
    then
        echo "Please enter a valid number."
    elif (( 10#$guess < correct ))
    then
        echo "Too low! Try again."
    elif (( 10#$guess > correct ))
    then
        echo "Too high! Try again."
    else
        echo "Congratulations! You guessed correctly!"
        break
    fi
done

