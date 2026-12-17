#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

# empty the tables so the script can be run again
echo "$($PSQL "TRUNCATE TABLE games, teams")"

# read games.csv line by line
cat games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  # skip the header line
  if [[ $YEAR != "year" ]]
  then
    # add both teams; an existing team is ignored
    $PSQL "INSERT INTO teams(name) VALUES('$WINNER'), ('$OPPONENT') ON CONFLICT (name) DO NOTHING"

    # add the game, looking up both team ids by name
    $PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals)
      VALUES($YEAR, '$ROUND',
        (SELECT team_id FROM teams WHERE name='$WINNER'),
        (SELECT team_id FROM teams WHERE name='$OPPONENT'),
        $WINNER_GOALS, $OPPONENT_GOALS)"
  fi
done
