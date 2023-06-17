
rm dict-amb-eng

awk -v FS="\t" -v OFS="\t" '{print $1,$2}' total-dict > dict-amb-eng

sed -i s/\'/"\\\'"/g ../data/dict-amb-eng

sed -i 's/\"/\\"/g' ./dict-amb-eng && sed -i 's&\/&\\/&g' ./dict-amb-eng && sed -i 's/\[/\\[/g' ./dict-amb-eng && sed -i 's/\]/\\]/g' ./dict-amb-eng && sed -i 's/(/\\(/g' ./dict-amb-eng && sed -i 's/)/\\)/g' ./dict-amb-eng





rm dict-eng-amb

awk -v FS="\t" -v OFS="\t" '{print $2,$1}' total-dict > dict-eng-amb

sed -i s/\'/"\\\'"/g ../data/dict-eng-amb

sed -i 's/\"/\\"/g' ./dict-eng-amb && sed -i 's&\/&\\/&g' ./dict-eng-amb && sed -i 's/\[/\\[/g' ./dict-eng-amb && sed -i 's/\]/\\]/g' ./dict-eng-amb && sed -i 's/(/\\(/g' ./dict-eng-amb && sed -i 's/)/\\)/g' ./dict-eng-amb


