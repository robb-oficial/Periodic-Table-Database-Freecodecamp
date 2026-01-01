#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"
# echo Please provide an element as an argument.
if [[ ! -z $1 ]]
  then
  if [[ $1 =~ ^[0-9]+$ ]]
    then
    SEARCH_ATOM_NUMBER_RESULT="$($PSQL "select * from elements where atomic_number=$1;")"
    # if element is found with atomic number
    if [[ ! -z $SEARCH_ATOM_NUMBER_RESULT ]]
      then
      ELEMENT_PROPERTIES="$($PSQL "select name,atomic_number,symbol,type,atomic_mass,melting_point_celsius,boiling_point_celsius from elements join properties USING(atomic_number) join types USING(type_id) where atomic_number=$1;")"
      echo $ELEMENT_PROPERTIES | while IFS='|' read NAME AT_NUMBER SYMBOL TYPE AT_MASS MELT_P BOIL_P
      do
        echo "The element with atomic number $AT_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $AT_MASS amu. $NAME has a melting point of $MELT_P celsius and a boiling point of $BOIL_P celsius."
      done
      exit 0
    fi
  fi
  # if element is found with name

  SEARCH_NAME_RESULT="$($PSQL "select * from elements where name='$1';")"
  if [[ ! -z $SEARCH_NAME_RESULT ]]
    then
    ELEMENT_PROPERTIES="$($PSQL "select name,atomic_number,symbol,type,atomic_mass,melting_point_celsius,boiling_point_celsius from elements join properties USING(atomic_number) join types USING(type_id) where name='$1';")"
    echo $ELEMENT_PROPERTIES | while IFS='|' read NAME AT_NUMBER SYMBOL TYPE AT_MASS MELT_P BOIL_P
    do
      echo "The element with atomic number $AT_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $AT_MASS amu. $NAME has a melting point of $MELT_P celsius and a boiling point of $BOIL_P celsius."
    done
    exit 0
  fi

  # if element is found with symbol
  SEARCH_SYMBOL_RESULT="$($PSQL "select * from elements where symbol='$1';")"
  if [[ ! -z $SEARCH_SYMBOL_RESULT ]]
    then
    ELEMENT_PROPERTIES="$($PSQL "select name,atomic_number,symbol,type,atomic_mass,melting_point_celsius,boiling_point_celsius from elements join properties USING(atomic_number) join types USING(type_id) where symbol='$1';")"
    echo $ELEMENT_PROPERTIES | while IFS='|' read NAME AT_NUMBER SYMBOL TYPE AT_MASS MELT_P BOIL_P
    do
      echo "The element with atomic number $AT_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $AT_MASS amu. $NAME has a melting point of $MELT_P celsius and a boiling point of $BOIL_P celsius."
    done
    exit 0
  else
    echo I could not find that element in the database.
  fi
else
  echo Please provide an element as an argument.
fi