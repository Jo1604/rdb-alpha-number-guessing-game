#!/bin/bash

#PSQL var

# MAIN() {
# echo "Enter your username:"
# read USERNAME

# Search username in database

# if not found

  # Enter username with games_played = 0

  # echo "Welcome, $USERNAME! It looks like this is your first time here."

# else
  # Search games_played in database

  # Search best_game in database

  # echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
# fi

# Generate secret number btw 1 and 1000

# echo "Guess the secret number between 1 and 1000:"
# read $GUESS
# GUESS_COUNT = 1

# goto GUESSING $SECRET_NUM $GUESS
#}

# GUESSING() {
  # if not INT 
    # echo "That is not an integer, guess again:"
    # read $GUESS
    # GUESS_COUNT = $GUESS_COUNT + 1
    # goto GUESSING $SECRET_NUM $GUESS
  # if $GUESS > $SECRET_NUM
    # echo "It's lower than that, guess again:"
    # read $GUESS
    # GUESS_COUNT = $GUESS_COUNT + 1
    # goto GUESSING $SECRET_NUM $GUESS
  #if $GUESS < $SECRET_NUM
    # echo "It's higher than that, guess again:"
    # read $GUESS
    # GUESS_COUNT = $GUESS_COUNT + 1
    # goto GUESSING $SECRET_NUM $GUESS
  # if $GUESS == $SECRET_NUM
      #goto END_GAME $GUESS_COUNT $SECRET_NUM
#}

# END_GAME(){
  # echo "You guessed it in $GUESS_COUNT tries. The secret number was $SECRET_NUM. Nice job!"
#}