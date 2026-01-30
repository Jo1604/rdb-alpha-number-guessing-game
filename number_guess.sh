#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

MAIN() {

 echo "Enter your username:"
 read USERNAME

# Search username in database
SEARCH_USER=$($PSQL "SELECT username FROM number_guess WHERE username='$USERNAME'")

# if not found
if [[ -z $SEARCH_USER ]]
then
  # Enter username with games_played = 0
  INPUT_NEW_USER=$($PSQL "INSERT INTO number_guess(username, games_played) VALUES('$USERNAME', 0)")

  echo "Welcome, $USERNAME! It looks like this is your first time here."

else
  # Search games_played in database
  GAMES_PLAYED=$($PSQL "SELECT games_played FROM number_guess WHERE username='$USERNAME'")

  # Search best_game in database
  BEST_GAME=$($PSQL "SELECT best_game FROM number_guess WHERE username='$USERNAME'")

  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

# Generate secret number btw 1 and 1000
SECRET_NUM=$(($RANDOM >> 5))    # 0 - 1024
while [[ $SECRET_NUM -gt 1001 ]]
do
  ADJUST=$(($RANDOM >> 11))
  SECRET_NUM=$(( $SECRET_NUM - $ADJUST))
done

echo "Guess the secret number between 1 and 1000:"
read GUESS
GUESS_COUNT=$((1))

GUESSING
}

GUESSING() {
  while [[ $GUESS -ne $SECRET_NUM ]]
  do
    if [[ ! $GUESS =~ ^[0-9]+$ ]]
    then
      echo "That is not an integer, guess again:"
      read GUESS
      GUESS_COUNT=$(( GUESS_COUNT + 1 ))
    elif [[ $GUESS -gt $SECRET_NUM ]]
    then
      echo "It's lower than that, guess again:"
      read GUESS
      GUESS_COUNT=$(( GUESS_COUNT + 1 ))
    elif [[ $GUESS -lt $SECRET_NUM ]]
    then
      echo "It's higher than that, guess again:"
      read GUESS
      GUESS_COUNT=$(( GUESS_COUNT + 1 ))
    fi
  done
  if [[ $GUESS -eq $SECRET_NUM ]]
  then
    echo "You guessed it in $GUESS_COUNT tries. The secret number was $SECRET_NUM. Nice job!"
    END_GAME
  fi
}

END_GAME() {
PRE_BEST_GAME=$($PSQL "SELECT best_game FROM number_guess WHERE username='$USERNAME'")

if [[ -z $PRE_BEST_GAME || $GUESS_COUNT -lt $PRE_BEST_GAME  ]]
then
  NEW_BEST_GAME=$($PSQL "UPDATE number_guess SET best_game=$GUESS_COUNT WHERE username='$USERNAME'")
fi

NEW_GAMES_PLAYED=$(( GAMES_PLAYED + 1 ))
UPDATE_GAMES_PLAYED=$($PSQL "UPDATE number_guess SET games_played=$NEW_GAMES_PLAYED WHERE username='$USERNAME'")
}
MAIN