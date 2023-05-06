#!/bin/bash

echo "___________________________________________"
echo "working on $dir"

# this loop deals with each image (i.e. each page)
for f in ./images/*.png
do

	# run the OCR, generating a .txt file for each image (each page)
	echo "    running OCR on $f"
	tesseract "${f%.*}".png "${f%.*}" --psm 6 2> blah
	rm blah

done

# join all those txt files into a single file
cat ./images/*.txt > ./final

# remove separate files
rm ./images/*.txt

# tidy up the output
#sh tidy.sh
