
import os

with open('DOT_Traffic_Speeds_NBE_Links.csv') as fin1, \
     open('DOT_Traffic_Speeds_NBE_LinkPoints.csv') as fin2, \
     open('DOT_Traffic_Speeds_NBE_LinkTable.csv', 'w') as fout:

    header = fin1.readline().strip() + ',LINK_POINTS'
    fout.write(header + os.linesep)
    fin2.readline()
    links_seen = set()
    for line1, line2 in zip(fin1, fin2):
        link_id = line1.split(',')[0]
        if not link_id in links_seen:
            links_seen.add(link_id)
            fout.write(line1.strip() + ',\"{}\"'.format(line2.strip()) + os.linesep)

