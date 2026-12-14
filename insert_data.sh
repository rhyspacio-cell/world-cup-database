#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi
RESET_RESULT=$($PSQL "TRUNCATE teams,games")
# Do not change code above this line. Use the PSQL variable above to query your database.
cat games.csv | while IFS="," read YEAR ROUND WINN OPP WINN_G OPP_G
do
  if [[ $YEAR != "year" ]]
  then
    # TEAM INITIALIZER
    WINN_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$WINN'")
    if [[ -z $WINN_ID ]]
    then
      INSERT_RES=$($PSQL "INSERT INTO teams(name) VALUES('$WINN')")
      WINN_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$WINN'")
    fi

    OPP_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$OPP'")
    if [[ -z $OPP_ID ]]
    then
      INSERT_RES=$($PSQL "INSERT INTO teams(name) VALUES('$OPP')")
      OPP_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$OPP'")
    fi
    # TEAM INITIALIZER

    INSERT_RES=$($PSQL "INSERT INTO games(year,round,winner_id,opponent_id,winner_goals,opponent_goals) VALUES($YEAR,'$ROUND',$WINN_ID,$OPP_ID,$WINN_G,$OPP_G)")

  fi
done
