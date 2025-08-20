
get_file_count() {
  echo $(find . -maxdepth 1 -type f | wc -l)
}
ask_guess() {
  echo "How many files are in the current directory?"
  read -p "Enter your guess: " guess
}
file_count=$(get_file_count)
while true; do
  ask_guess
  
  if [[ ! "$guess" =~ ^[0-9]+$ ]]; then
    echo "Please enter a valid number."
    continue
  fi

  if (( guess < file_count )); then
    echo "Your guess is too low. Try again."
  elif (( guess > file_count )); then
    echo "Your guess is too high. Try again."
  else
    echo "Congratulations! You guessed the correct number of files."
    break
  fi
done
