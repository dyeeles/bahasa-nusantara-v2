for i in 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 62 63 64 65 66 67 68 69 70 71 72 73 74 75 76 77 78 79 80 81 82 83 84 85 86 87 88 89 90 91 92 93 94 95 96 97 98 99
do
	# pull source of dict page
	curl https://dict.unpatti.ac.id/?page=$i > page
	
	# trim top to first entry
	sed -i '1,127d' page
	
	# trim bottom to last definition
	head -n -36 page > pageb
	
	# cut out lines not containing word or definition
	#sed -i '/TR/d' pageb
	grep "<TD " pageb > pagec

	#delete first 95 characters from every other line
	sed -i '1~2 s/^.\{,95\}//' pagec
	
	# delete first 75 from the ones in between
	sed -i '2~2 s/^.\{,75\}//' pagec
	
	# delete the last 35 characters from every other line
	sed -i '1~2 s/.\{0,35\}$//' pagec
	
	# delete the last 26 characters from every other line
	sed -i '2~2 s/.\{0,26\}$//' pagec
	
	# extract words
	awk 'NR % 2 == 1' pagec > page-words
	
	# extract definitions
	awk 'NR % 2 == 0' pagec > page-definitions
	
	# join into tsv
	paste -d"\t" page-words page-definitions > page$i
	
	# clean up
	rm page
	rm pageb
	rm pagec
	rm page-words
	rm page-definitions
done

cat page* > devin1

rm page*

for i in 100 101 102 103 104 105 106 107 108 109 110 111 112 113 114 115 116 117 118 119 120 121 122 123 124 125 126 127
do
	# pull source of dict page
	curl https://dict.unpatti.ac.id/?page=$i > page
	
	# trim top to first entry
	sed -i '1,127d' page
	
	# trim bottom to last definition
	head -n -36 page > pageb
	
	# cut out lines not containing word or definition
	#sed -i '/TR/d' pageb
	grep "<TD " pageb > pagec

	#delete first 95 characters from every other line
	sed -i '1~2 s/^.\{,95\}//' pagec
	
	# delete first 75 from the ones in between
	sed -i '2~2 s/^.\{,75\}//' pagec
	
	# delete the last 35 characters from every other line
	sed -i '1~2 s/.\{0,35\}$//' pagec
	
	# delete the last 26 characters from every other line
	sed -i '2~2 s/.\{0,26\}$//' pagec
	
	# extract words
	awk 'NR % 2 == 1' pagec > page-words
	
	# extract definitions
	awk 'NR % 2 == 0' pagec > page-definitions
	
	# join into tsv
	paste -d"\t" page-words page-definitions > page$i
	
	# clean up
	rm page
	rm pageb
	rm pagec
	rm page-words
	rm page-definitions
done

cat page* > devin2

rm page*

cat devin* > devin

rm devin1

rm devin2
