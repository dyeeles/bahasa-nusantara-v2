#!/bin/bash

grep "	fish	" ../data/total-dict > blah0
grep "	fish," ../data/total-dict > blah1
grep ",fish	" ../data/total-dict > blah2
cat blah0 blah1 blah2 > blah3
sort blah3 > blah4

while read line
do

  word=`echo "$line" | awk -v FS='\t' '{print $1}'`
  translation=`echo "$line" | awk -v FS='\t' '{print $2}'`
  number=`echo "$line" | awk -v FS='\t' '{print $3}'`
  grammar=`echo "$line" | awk -v FS='\t' '{print $4}'`
  category=`echo "$line" | awk -v FS='\t' '{print $5}'`


  if [ "$number" = "-" ]
  then
    echo "**$word** &emsp; $translation &emsp; <span style="color:silver">*$grammar*</span>" >> file.txt
  else
    echo "**$word<sub>$number</sub>** &emsp; $translation &emsp; <span style="color:silver">*$grammar*</span>" >> file.txt
  fi

done<./blah4

# sort so that the subscript entries are in the right order
sort file.txt > dict-fish.md

# add extra linebreaks between every line
sed -i G dict-fish.md

sed -i 's/_1/\<sub\>1\<\/sub\>/g' dict-fish.md
sed -i 's/_2/\<sub\>2\<\/sub\>/g' dict-fish.md
sed -i 's/_3/\<sub\>3\<\/sub\>/g' dict-fish.md
sed -i 's/_4/\<sub\>4\<\/sub\>/g' dict-fish.md
sed -i 's/_5/\<sub\>5\<\/sub\>/g' dict-fish.md
sed -i 's/_6/\<sub\>6\<\/sub\>/g' dict-fish.md
sed -i 's/_7/\<sub\>7\<\/sub\>/g' dict-fish.md
sed -i 's/_8/\<sub\>8\<\/sub\>/g' dict-fish.md
sed -i 's/_9/\<sub\>9\<\/sub\>/g' dict-fish.md

rm file.txt
rm blah*

