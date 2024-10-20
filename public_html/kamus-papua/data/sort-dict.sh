
rm dict-pap-eng

awk -v FS="\t" -v OFS="\t" '{print $1,$2}' total-dict > dict-pap-eng

sed -i s/\'/"\\\'"/g ../data/dict-pap-eng

sed -i 's/\"/\\"/g' ./dict-pap-eng && sed -i 's&\/&\\/&g' ./dict-pap-eng && sed -i 's/\[/\\[/g' ./dict-pap-eng && sed -i 's/\]/\\]/g' ./dict-pap-eng && sed -i 's/(/\\(/g' ./dict-pap-eng && sed -i 's/)/\\)/g' ./dict-pap-eng





rm dict-eng-pap

awk -v FS="\t" -v OFS="\t" '{print $2,$1}' total-dict > dict-eng-pap

sed -i s/\'/"\\\'"/g ../data/dict-eng-pap

sed -i 's/\"/\\"/g' ./dict-eng-pap && sed -i 's&\/&\\/&g' ./dict-eng-pap && sed -i 's/\[/\\[/g' ./dict-eng-pap && sed -i 's/\]/\\]/g' ./dict-eng-pap && sed -i 's/(/\\(/g' ./dict-eng-pap && sed -i 's/)/\\)/g' ./dict-eng-pap


