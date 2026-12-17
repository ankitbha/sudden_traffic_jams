#!/bin/bash

# this script takes the raw traffic speeds csv file and produces two
# useful output files that are much smaller and easier to handle,
# without losing any valuable information

# step 1: select only the useful columns for our analysis. Rather than
# having all the link information in every row repeated, we can save
# significant amount of space by having only columns 1-6 in this
# table, and then having a separate table mapping link IDs to link
# points and link names. That table is only about 150 rows big.
cut -d "," -f 1,2,3,4,5,6 DOT_Traffic_Speeds_NBE.csv > DOT_Traffic_Speeds_NBE_Cut.csv

# step 2: we need the link points in column 7, but it is not directly
# accessible because it has commas (field separators) within double
# quotes, which "cut" utility cannot easily process
cut -d "\"" -f 2 DOT_Traffic_Speeds_NBE.csv > DOT_Traffic_Speeds_NBE_LinkPoints.csv
cut -d "\"" -f 1,3 DOT_Traffic_Speeds_NBE.csv > DOT_Traffic_Speeds_NBE_Cut_2.csv
cut -d "," -f 6,13 DOT_Traffic_Speeds_NBE_Cut_2.csv > DOT_Traffic_Speeds_NBE_Links.csv
rm DOT_Traffic_Speeds_NBE_LinkPoints.csv
rm DOT_Traffic_Speeds_NBE_Cut_2.csv

# step 3: put Links.csv and LinkPoints.csv together
python make_link_table.py
rm DOT_Traffic_Speeds_NBE_Links.csv
rm DOT_Traffic_Speeds_NBE_LinkPoints.csv
