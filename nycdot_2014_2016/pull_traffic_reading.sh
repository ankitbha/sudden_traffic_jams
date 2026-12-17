let offset=0
let count=1

while true; do
	echo 'Offset:' $offset

	outfilename=traffic_reading_$count.csv

	mysql -h 10.230.9.183 -u reader traffic -B -e "select * from \`reading\` limit 10000000 offset $offset;" | sed 's/\t/,/g;s/\n//g' > $outfilename
	
	if [[ ! -s $outfilename ]]; then
		break
	fi

	let offset=$offset+10000000
	let count=$count+1	
done
