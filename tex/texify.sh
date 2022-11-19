#!/bin/bash

# now do all the entries
# they'll be of the form:
# \entry{word}{grammar}{etymology}{translation}

rm -r dicts
mkdir dicts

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



  # make the animal, fish, etc. chapters
  # ANIMAL
  if [ "$category" = "animal" ] || [ "$category" = "fish,animal" ] || [ "$category" = "animal,fish" ] || [ "$category" = "food,animal" ] || [ "$category" = "animal,food" ]
  then

    if [ "$number" = "-" ]
    then
      echo "\\\animalentry{$word}{$translation}" >> file-animal.txt
    else
      echo "\\\animalentry{$word\\\textsubscript{$number}}{$translation}" >> file-animal.txt
    fi

  fi


  # make the animal, fish, etc. chapters
  # FISH
  if [ "$category" = "fish" ] || [ "$category" = "fish,animal" ] || [ "$category" = "animal,fish" ]
  then

    if [ "$number" = "-" ]
    then
      echo "\\\fishentry{$word}{$translation}" >> file-fish.txt
    else
      echo "\\\fishentry{$word\\\textsubscript{$number}}{$translation}" >> file-fish.txt
    fi

  fi


  # make the animal, fish, etc. chapters
  # PLANT
  if [ "$category" = "plant" ] || [ "$category" = "plant,food" ] || [ "$category" = "food,plant" ] || [ "$category" = "plant,culture" ] || [ "$category" = "culture,plant" ]
  then

    if [ "$number" = "-" ]
    then
      echo "\\\plantentry{$word}{$translation}" >> file-plant.txt
    else
      echo "\\\plantentry{$word\\\textsubscript{$number}}{$translation}" >> file-plant.txt
    fi

  fi




  # make the animal, fish, etc. chapters
  # EXPRESSION
  if [ "$grammar" = "interjection" ]
  then

    if [ "$number" = "-" ]
    then
      echo "\\\expressionentry{$word}{$translation}" >> file-expression.txt
    else
      echo "\\\expressionentry{$word\\\textsubscript{$number}}{$translation}" >> file-expression.txt
    fi

  fi





done<../data/total-dict

# sort so that the subscript entries are in the right order
sort file.txt > processing-dict
sort file-animal.txt > processing-dict-animal
sort file-fish.txt > processing-dict-fish
sort file-plant.txt > processing-dict-plant
sort file-expression.txt > processing-dict-expression

# change instances of "see blah_1"
sed -i "s/_1/\\\textsubscript{1}/g" processing-dict*
sed -i "s/_2/\\\textsubscript{2}/g" processing-dict*
sed -i "s/_3/\\\textsubscript{3}/g" processing-dict*

# bold words in [see blah]
#sed -i 's/\[see\ /\[see\ \\bfseries{/g' processing-dict*
#sed -i 's/\]/}\]/g' processing-dict*

# get quotation marks mostly right for tex
sed -i "s/\ '/\ \`/g" processing-dict*
sed -i 's/\ "/\ ``/g' processing-dict*
sed -i 's/{"/{``/g' processing-dict*
sed -i "s/\"\ /''\ /g" processing-dict*
sed -i "s/\"}/''}/g" processing-dict*

# some other issues that came up
sed -i 's/\[imperative\}\]\}/\[imperative\]\}/g' processing-dict*
sed -i 's/smoothing\ effect\}\]/smoothing\ effect\]/g' processing-dict*
sed -i 's/\[verb\}\]ed/\[verb\]ed/g' processing-dict*
sed -i 's/\[sagu\ lempeng\}\]/\[sagu\ lempeng\]/g' processing-dict*
sed -i 's/\[their\}\]/\[their\]/g' processing-dict*

rm file.txt
rm file-*.txt

# break up into files for each letter
for letter in a b c d e f g h i j k l m n o p q r s t u v w x y z
do

	grep "^.entry{$letter" processing-dict > ./dicts/dict-$letter

	# add header stuff to each dict...
	echo "% Begin two column format" >> header-tmp
	echo "\\\begin{multicols}{2}" >> header-tmp
	cat header-tmp ./dicts/dict-$letter > ./dicts/dict-$letter.tex
	rm header-tmp
	rm ./dicts/dict-$letter

	# ...and footer stuff to close things up
	echo "\\\end{multicols}" >> ./dicts/dict-$letter.tex
done

# (and combine the dicts for y and z because they're so small)
cat ./dicts/dict-y.tex ./dicts/dict-z.tex > ./dicts/dict-yz.tex
rm ./dicts/dict-y.tex ./dicts/dict-z.tex

rm processing-dict


# and now the animal etc. chapters
# break up into files for each letter
for letter in animal fish plant expression
do

	mv processing-dict-$letter ./dicts/dict-$letter

	# add header stuff to each dict...
	echo "% Begin two column format" >> header-tmp
	echo "\\\begin{multicols}{2}" >> header-tmp
	cat header-tmp ./dicts/dict-$letter > ./dicts/dict-$letter.tex
	rm header-tmp
	rm ./dicts/dict-$letter

	# ...and footer stuff to close things up
	echo "\\\end{multicols}" >> ./dicts/dict-$letter.tex
done

rm processing-dict-*


