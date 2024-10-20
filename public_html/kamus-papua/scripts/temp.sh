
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


