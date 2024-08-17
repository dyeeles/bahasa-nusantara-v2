#!/usr/bin/env bash

while read line
do

  word=`echo "$line" | awk -v FS='\t' '{print $1}'`
  translation=`echo "$line" | awk -v FS='\t' '{print $2}'`
  number=`echo "$line" | awk -v FS='\t' '{print $3}'`
  grammar=`echo "$line" | awk -v FS='\t' '{print $4}'`

  if [ "$number" = "-" ]
  then
    echo "**$word** &emsp; $translation &emsp; <span style="color:silver">*$grammar*</span>" >> file.txt
  else
    echo "**$word<sub>$number</sub>** &emsp; $translation &emsp; <span style="color:silver">*$grammar*</span>" >> file.txt
  fi

done<../data/total-dict

# sort so that the subscript entries are in the right order
sort file.txt > total-dict-blog

# change instances of "see blah_1"
sed -i 's/_1/\<sub\>1\<\/sub\>/g' total-dict-blog
sed -i 's/_2/\<sub\>2\<\/sub\>/g' total-dict-blog
sed -i 's/_3/\<sub\>3\<\/sub\>/g' total-dict-blog
sed -i 's/_4/\<sub\>4\<\/sub\>/g' total-dict-blog
sed -i 's/_5/\<sub\>5\<\/sub\>/g' total-dict-blog
sed -i 's/_6/\<sub\>6\<\/sub\>/g' total-dict-blog
sed -i 's/_7/\<sub\>7\<\/sub\>/g' total-dict-blog
sed -i 's/_8/\<sub\>8\<\/sub\>/g' total-dict-blog
sed -i 's/_9/\<sub\>9\<\/sub\>/g' total-dict-blog

rm file.txt

# break up into files for each letter
for letter in a b c d e f g h i j k l m n o p r s t u v w y z
do

	grep "^\*\*$letter" total-dict-blog > dict-$letter
	cat header dict-$letter > dict-$letter.md
	rm dict-$letter

	if [ "$letter" = "a" ]
	then
		sed -i 's/Part\ of\ an\ ongoing/The\ first\ part\ of\ (hopefully)\ an\ ongoing/g' dict-$letter.md
		sed -i 's/title\ \=\ \"B/title\ \=\ \"A/g' dict-$letter.md
		sed -i 's/2022-08-05/2022-08-02/g' dict-$letter.md
	fi

	if [ "$letter" = "b" ]
	then
		sed -i 's/title\ \=\ \"B/title\ \=\ \"B/g' dict-$letter.md
		sed -i 's/2022-08-05/2022-08-05/g' dict-$letter.md
	fi

	if [ "$letter" = "c" ]
	then
		sed -i 's/title\ \=\ \"B/title\ \=\ \"C/g' dict-$letter.md
		sed -i 's/2022-08-05/2022-08-09/g' dict-$letter.md
	fi

	if [ "$letter" = "d" ]
	then
		sed -i 's/title\ \=\ \"B/title\ \=\ \"D/g' dict-$letter.md
		sed -i 's/2022-08-05/2022-08-10/g' dict-$letter.md
	fi

	if [ "$letter" = "e" ]
	then
		sed -i 's/title\ \=\ \"B/title\ \=\ \"E/g' dict-$letter.md
		sed -i 's/2022-08-05/2022-08-11/g' dict-$letter.md
	fi

	if [ "$letter" = "f" ]
	then
		sed -i 's/title\ \=\ \"B/title\ \=\ \"F/g' dict-$letter.md
		sed -i 's/2022-08-05/2022-08-12/g' dict-$letter.md
	fi

	if [ "$letter" = "g" ]
	then
		sed -i 's/title\ \=\ \"B/title\ \=\ \"G/g' dict-$letter.md
		sed -i 's/2022-08-05/2022-08-13/g' dict-$letter.md
	fi

	if [ "$letter" = "h" ]
	then
		sed -i 's/title\ \=\ \"B/title\ \=\ \"H/g' dict-$letter.md
		sed -i 's/2022-08-05/2022-08-14/g' dict-$letter.md
	fi

	if [ "$letter" = "i" ]
	then
		sed -i 's/title\ \=\ \"B/title\ \=\ \"I/g' dict-$letter.md
		sed -i 's/2022-08-05/2022-08-15/g' dict-$letter.md
	fi

	if [ "$letter" = "j" ]
	then
		sed -i 's/title\ \=\ \"B/title\ \=\ \"J/g' dict-$letter.md
		sed -i 's/2022-08-05/2022-08-18/g' dict-$letter.md
	fi

	if [ "$letter" = "k" ]
	then
		sed -i 's/title\ \=\ \"B/title\ \=\ \"K/g' dict-$letter.md
		sed -i 's/2022-08-05/2022-08-30/g' dict-$letter.md
	fi

	if [ "$letter" = "l" ]
	then
		sed -i 's/title\ \=\ \"B/title\ \=\ \"L/g' dict-$letter.md
		sed -i 's/2022-08-05/2022-08-31/g' dict-$letter.md
	fi

	if [ "$letter" = "m" ]
	then
		sed -i 's/title\ \=\ \"B/title\ \=\ \"M/g' dict-$letter.md
		sed -i 's/2022-08-05/2022-09-05/g' dict-$letter.md
	fi

	if [ "$letter" = "n" ]
	then
		sed -i 's/title\ \=\ \"B/title\ \=\ \"N/g' dict-$letter.md
		sed -i 's/2022-08-05/2022-09-12/g' dict-$letter.md
	fi

	if [ "$letter" = "o" ]
	then
		sed -i 's/title\ \=\ \"B/title\ \=\ \"O/g' dict-$letter.md
		sed -i 's/2022-08-05/2022-09-14/g' dict-$letter.md
	fi

	if [ "$letter" = "p" ]
	then
		sed -i 's/title\ \=\ \"B/title\ \=\ \"P/g' dict-$letter.md
		sed -i 's/2022-08-05/2022-09-17/g' dict-$letter.md
	fi

	if [ "$letter" = "r" ]
	then
		sed -i 's/title\ \=\ \"B/title\ \=\ \"R/g' dict-$letter.md
		sed -i 's/2022-08-05/2022-09-20/g' dict-$letter.md
	fi

	if [ "$letter" = "s" ]
	then
		sed -i 's/title\ \=\ \"B/title\ \=\ \"S/g' dict-$letter.md
		sed -i 's/2022-08-05/2022-09-23/g' dict-$letter.md
	fi

	if [ "$letter" = "t" ]
	then
		sed -i 's/title\ \=\ \"B/title\ \=\ \"T/g' dict-$letter.md
		sed -i 's/2022-08-05/2022-09-26/g' dict-$letter.md
	fi

	if [ "$letter" = "u" ]
	then
		sed -i 's/title\ \=\ \"B/title\ \=\ \"U/g' dict-$letter.md
		sed -i 's/2022-08-05/2022-09-29/g' dict-$letter.md
	fi

	if [ "$letter" = "v" ]
	then
		sed -i 's/title\ \=\ \"B/title\ \=\ \"V/g' dict-$letter.md
		sed -i 's/2022-08-05/2022-09-31/g' dict-$letter.md
	fi

	if [ "$letter" = "w" ]
	then
		sed -i 's/title\ \=\ \"B/title\ \=\ \"W/g' dict-$letter.md
		sed -i 's/2022-08-05/2022-10-02/g' dict-$letter.md
	fi

	if [ "$letter" = "y" ]
	then
		sed -i 's/title\ \=\ \"B/title\ \=\ \"Y/g' dict-$letter.md
		sed -i 's/2022-08-05/2022-10-04/g' dict-$letter.md
	fi


	if [ "$letter" = "z" ]
	then
		sed -i 's/Part\ of\ an\ ongoing/The\ last\ part\ of\ an\ ongoing/g' dict-$letter.md
		sed -i 's/title\ \=\ \"B/title\ \=\ \"Z/g' dict-$letter.md
		sed -i 's/2022-08-05/2022-10-10/g' dict-$letter.md
	fi

done

# add extra linebreaks between every line
sed -i G dict-*

rm total-dict-blog

