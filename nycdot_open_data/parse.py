
import sys
from datetime import datetime

# provide as input the traffic speeds csv file ("DOT_Traffic_Speeds_NBE_Cut.csv")
with open(sys.argv[1]) as fin:
    header = fin.readline().split(',')
    # for ii, name in enumerate(header):
    #     print(ii, name)
    for line in fin:
        vid, speed, travel_time, status, ts, link_id = line.split(',')
        ts = datetime.strptime(ts, '%m/%d/%Y').strftime()
        
