#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=number_guess"

MAIN_MENU() {

  echo -e "Enter your username:"
  read USERNAME
  
  USER_ID="$($PSQL "")"
  SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))

  if [[ -z $USER_ID ]]
  then
    echo "Welcome, $USERNAME! It looks like this is your first time here."
  else
    GAMES_PLAYED="$($PSQL "")"
    BEST_GAME="$($PSQL "")"
    echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
  fi

  echo "Guess the secret number between 1 and 1000:"
  read GUESS

  NUMBER_OF_GUESSES=0

  while true
  do
    ((NUMBER_OF_GUESSES++))

    if [[ $GUESS =~ ^[0-9]+$ ]]
    then

      if [[ $GUESS -lt $SECRET_NUMBER ]]
      then
        echo "It's higher than that, guess again:"
        read GUESS

      elif [[ $GUESS -gt $SECRET_NUMBER ]]
      then    
        echo "It's lower than that, guess again:"
        read GUESS

      else
        echo "You guessed it in $NUMBER_OF_GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"
        exit
      fi

    else      
      echo "That is not an integer, guess again:"
      read GUESS      
    fi

  done  

}

MAIN_MENU