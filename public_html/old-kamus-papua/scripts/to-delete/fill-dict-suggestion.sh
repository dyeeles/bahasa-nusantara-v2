# TO-DO
# have it automatically make a list of the langs and use those in the INSERT bit (currently done manually)

# the main sql instruction stuff

# put raw dict data in the right form for SQL:

# delete first column
#cut -d'	' -f2- ../data/dict-half > ../data/dict-half-SQL

# delete first line
#sed -i 1d ../data/dict-half-SQL





# make a copy to work on
cp ../data/dict-pap ../data/dict-pap-temp

# deal with the apostrophe in some of the phrases
#sed -i s/\'/"\\\'"/g ../data/dict-pap-temp
#sed -i 's/\"/\\"/g' ../data/dict-pap-temp && sed -i 's&\/&\\/&g' ./dict-pap-temp && sed -i 's/\[/\\[/g' ./dict-pap-temp && sed -i 's/\]/\\]/g' ./dict-pap-temp && sed -i 's/(/\\(/g' ./dict-pap-temp && sed -i 's/)/\\)/g' ./dict-pap-temp

# add a column for the voting
#awk 'BEGIN{OFS="\t"} {print $0 "\t\<td\>\<button\ id\=\\\"upvoteButton\\\"\ style\=\\\"font\-size\:\ 24px\;\ color\:\ green\;\\\"\>✓\<\/button\>\<button\ id\=\\\"downvoteButton\\\"\ style\=\\\"font\-size\:\ 24px\;\ color\:\ red\;\\\"\>✗\<\/button\>\<p\>\<b\ id\=\\\"upvoteCount\\\"\ style\=\\\"color\:\ green\;\\\"\>\<\/b\>\<b\ id\=\\\"downvoteCount\\\"\ style\=\\\"color\:\ red\;\\\"\>\<\/b\>\<\/p\>\<\/td\>"}' ../data/dict-pap-temp > ../data/dict-pap-temp2
awk 'BEGIN{OFS="\t"} {print $0 "\t\<td\><input\ type\=\\\"text\\\"\ class\=\\\"text\-input\\\"\ data\-row\=\\\"BLEEP\\\"\>\<\/td\>"; i++}' ../data/dict-pap-temp > ../data/dict-pap-temp2

# set correct data-row value
awk '{gsub("BLEEP", ++i)} 1' ../data/dict-pap-temp2 > ../data/dict-pap-temp3

mv ../data/dict-pap-temp3 ../data/dict-pap-temp

# add stuff to the end of every line
sed -i "s/$/'\ );/" ../data/dict-pap-temp

# add stuff to the beginning of every line
sed -i "s/^/INSERT\ INTO\ PapEng\ (\ papua,\ english,\ vote\ )\ values\ (\ '/" ../data/dict-pap-temp

# replace all the tabs
sed -i "s/\t/',\ '/g" ../data/dict-pap-temp

# some spacing
sed -i '1i\\' ../data/dict-pap-temp
echo "" >> ../data/dict-pap-temp


# bring all that dict into the file

cat header ../data/dict-pap-temp footer > ./fill-dict.php


# then run the php file with
php ./fill-dict.php

rm ./fill-dict.php

#rm ../data/dict-pap-temp


