# TO-DO
# have it automatically make a list of the langs and use those in the INSERT bit (currently done manually)

# the main sql instruction stuff

# put raw dict data in the right form for SQL:

# delete first column
#cut -d'	' -f2- ../data/dict-half > ../data/dict-half-SQL

# delete first line
#sed -i 1d ../data/dict-half-SQL





# make a copy to work on
cp ../data/dict-pap-eng ../data/dict-pap-eng-temp

# deal with the apostrophe in some of the phrases
#sed -i s/\'/"\\\'"/g ../data/dict-pap-eng-temp
#sed -i 's/\"/\\"/g' ../data/dict-pap-eng-temp && sed -i 's&\/&\\/&g' ./dict-pap-eng-temp && sed -i 's/\[/\\[/g' ./dict-pap-eng-temp && sed -i 's/\]/\\]/g' ./dict-pap-eng-temp && sed -i 's/(/\\(/g' ./dict-pap-eng-temp && sed -i 's/)/\\)/g' ./dict-pap-eng-temp

# add stuff to the end of every line
sed -i "s/$/'\ );/" ../data/dict-pap-eng-temp

# add stuff to the beginning of every line
sed -i "s/^/INSERT\ INTO\ PapEng\ (\ papua,\ english\ )\ values\ (\ '/" ../data/dict-pap-eng-temp

# replace all the tabs
sed -i "s/\t/',\ '/g" ../data/dict-pap-eng-temp

# some spacing
sed -i '1i\\' ../data/dict-pap-eng-temp
echo "" >> ../data/dict-pap-eng-temp


# bring all that dict into the file

cat header ../data/dict-pap-eng-temp footer > ./fill-dict.php


# then run the php file with
php ./fill-dict.php

rm ./fill-dict.php

rm ../data/dict-pap-eng-temp


# ------------------
# REPEAT FOR ENG-AMB
# ------------------



# make a copy to work on
cp ../data/dict-eng-pap ../data/dict-eng-pap-temp

# deal with the apostrophe in some of the phrases
#sed -i s/\'/"\\\'"/g ../data/dict-eng-pap-temp
#sed -i 's/\"/\\"/g' ../data/dict-eng-pap-temp && sed -i 's&\/&\\/&g' ./dict-eng-pap-temp && sed -i 's/\[/\\[/g' ./dict-eng-pap-temp && sed -i 's/\]/\\]/g' ./dict-eng-pap-temp && sed -i 's/(/\\(/g' ./dict-eng-pap-temp && sed -i 's/)/\\)/g' ./dict-eng-pap-temp

# add stuff to the end of every line
sed -i "s/$/'\ );/" ../data/dict-eng-pap-temp

# add stuff to the beginning of every line
sed -i "s/^/INSERT\ INTO\ EngPap\ (\ english,\ papua\ )\ values\ (\ '/" ../data/dict-eng-pap-temp

# replace all the tabs
sed -i "s/\t/',\ '/g" ../data/dict-eng-pap-temp

# some spacing
sed -i '1i\\' ../data/dict-eng-pap-temp
echo "" >> ../data/dict-eng-pap-temp


# bring all that dict into the file

cat header ../data/dict-eng-pap-temp footer > ./fill-dict.php


# then run the php file with
php ./fill-dict.php

rm ./fill-dict.php

rm ../data/dict-eng-pap-temp


