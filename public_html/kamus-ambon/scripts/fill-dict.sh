# TODO
# have it automatically make a list of the langs and use those in the INSERT bit (currently done manually)

# the main sql instruction stuff

# put raw dict data in the right form for SQL:

# delete first column
#cut -d'	' -f2- ../data/dict-half > ../data/dict-half-SQL

# delete first line
#sed -i 1d ../data/dict-half-SQL





# make a copy to work on
cp ../data/dict-amb-eng ../data/dict-amb-eng-temp

# deal with the apostrophe in some of the phrases
#sed -i s/\'/"\\\'"/g ../data/dict-amb-eng-temp
#sed -i 's/\"/\\"/g' ../data/dict-amb-eng-temp && sed -i 's&\/&\\/&g' ./dict-amb-eng-temp && sed -i 's/\[/\\[/g' ./dict-amb-eng-temp && sed -i 's/\]/\\]/g' ./dict-amb-eng-temp && sed -i 's/(/\\(/g' ./dict-amb-eng-temp && sed -i 's/)/\\)/g' ./dict-amb-eng-temp

# add stuff to the end of every line
sed -i "s/$/'\ );/" ../data/dict-amb-eng-temp

# add stuff to the beginning of every line
sed -i "s/^/INSERT\ INTO\ AmbEng\ (\ ambon,\ english\ )\ values\ (\ '/" ../data/dict-amb-eng-temp

# replace all the tabs
sed -i "s/\t/',\ '/g" ../data/dict-amb-eng-temp

# some spacing
sed -i '1i\\' ../data/dict-amb-eng-temp
echo "" >> ../data/dict-amb-eng-temp


# bring all that dict into the file

cat header ../data/dict-amb-eng-temp footer > ./fill-dict.php


# then run the php file with
php ./fill-dict.php

rm ./fill-dict.php

rm ../data/dict-amb-eng-temp


# ------------------
# REPEAT FOR ENG-AMB
# ------------------



# make a copy to work on
cp ../data/dict-eng-amb ../data/dict-eng-amb-temp

# deal with the apostrophe in some of the phrases
#sed -i s/\'/"\\\'"/g ../data/dict-eng-amb-temp
#sed -i 's/\"/\\"/g' ../data/dict-eng-amb-temp && sed -i 's&\/&\\/&g' ./dict-eng-amb-temp && sed -i 's/\[/\\[/g' ./dict-eng-amb-temp && sed -i 's/\]/\\]/g' ./dict-eng-amb-temp && sed -i 's/(/\\(/g' ./dict-eng-amb-temp && sed -i 's/)/\\)/g' ./dict-eng-amb-temp

# add stuff to the end of every line
sed -i "s/$/'\ );/" ../data/dict-eng-amb-temp

# add stuff to the beginning of every line
sed -i "s/^/INSERT\ INTO\ EngAmb\ (\ english,\ ambon\ )\ values\ (\ '/" ../data/dict-eng-amb-temp

# replace all the tabs
sed -i "s/\t/',\ '/g" ../data/dict-eng-amb-temp

# some spacing
sed -i '1i\\' ../data/dict-eng-amb-temp
echo "" >> ../data/dict-eng-amb-temp


# bring all that dict into the file

cat header ../data/dict-eng-amb-temp footer > ./fill-dict.php


# then run the php file with
php ./fill-dict.php

rm ./fill-dict.php

rm ../data/dict-eng-amb-temp


