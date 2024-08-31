FILE='./dict-j.md'

# remove top chunk of file
sed -i '1,24d' "$FILE"

# remove all instances of *
sed -i 's/\*//g' "$FILE"

# change spacer to tab
sed -i 's/ 　 /\t/g' "$FILE"

# something for multiple definitions
sed -i 's/｜/|/g' "$FILE"

# remove lines between entries
sed -n '2~2!p' "$FILE" > test2

rm "$FILE"

mv test2 "$FILE"
