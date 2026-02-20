#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.


$PSQL "TRUNCATE games,teams;"

cat games.csv |tail -n +2 | cut -d',' -f3,4 |tr ',' '\n'|sort|uniq |while read TEAM
#break down everything into a list of all teams that play that is unique
do
  $PSQL "Insert into teams(name) Values('$TEAM');"
done




cat games.csv |tail -n +2| while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
#get numeric from teams
  WINNER_ID=$($PSQL"SELECT team_id from teams where name='$WINNER';")
  OPPONENT_ID=$($PSQL"SELECT team_id FROM teams where name='$OPPONENT';")

#add to list
  $PSQL "insert into games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) Values ($YEAR, '$ROUND', $WINNER_ID, $OPPONENT_ID, $WINNER_GOALS, $OPPONENT_GOALS);"
done

