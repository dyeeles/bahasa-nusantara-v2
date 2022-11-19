#!/bin/bash

# now do all the entries
# they'll be of the form:
# \entry{word}{grammar}{etymology}{translation}

while read line
do

  word=`echo "$line" | awk -v FS='\t' '{print $1}'`
  translation=`echo "$line" | awk -v FS='\t' '{print $2}'`
  number=`echo "$line" | awk -v FS='\t' '{print $3}'`
  grammar=`echo "$line" | awk -v FS='\t' '{print $4}'`
  category=`echo "$line" | awk -v FS='\t' '{print $5}'`

  if [ "$number" = "-" ]
  then
    echo "\\\entry{$word}{$translation}" >> file.txt
  else
    echo "\\\entry{$word\\\textsubscript{$number}}{$translation}" >> file.txt
  fi

done<../data/total-dict
