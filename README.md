# Sudden traffic jams

Code, data and paper source for the sudden traffic jams project. It is the "Sudden traffic
jams" chapter of Ankit Bhardwaj's thesis and the 2023 paper "Understanding Sudden Traffic Jams:
From Emergence to Impact". The authors are Ankit Bhardwaj, Shiva R. Iyer, Sriram Ramesh, Jerome
White and Lakshminarayanan Subramanian.

## The project in brief

The project studies traffic jams that form quickly. It uses two kinds of jam:

- A **sudden jam** is a sharp drop in a road segment's speed within a few minutes. It needs
  minute-by-minute data, which only the New York City Department of Transportation (NYC DOT)
  feed has.
- A **slowdown jam** is an hour in which a segment's average speed falls below a threshold. The
  threshold comes from two speeds, s1 and s2, where the segment's speed distribution bends.

A road segment is a stretch of road between two junctions.

The slowdown jams use Uber Movement data. Uber Movement was Uber's public data service. It
published average road speeds and travel times computed from Uber trips. Uber has since shut the
service down. Its data was shared under the Creative Commons Attribution-NonCommercial 3.0 license,
so the Nairobi data here may be used for non-commercial work only, with this credit: "Data retrieved
from Uber Movement, (c) 2020 Uber Technologies, Inc., https://movement.uber.com".

## What is in the repository

| Folder | What it holds |
|---|---|
| Top level, `notebooks/`, `scripts/` | The analysis code. It comes from co-author Shiva Iyer's public repository [shivariyer/traffic-jams-uber](https://github.com/shivariyer/traffic-jams-uber), with its git history kept. |
| `dataprep/` | Small prepared Nairobi tables, from the same repository. |
| `nycdot_2014_2016/` | The script that exported the 2014–2016 NYC DOT feed from its database. Also two tables that name the 153 road segments and give their locations. |
| `nycdot_open_data/` | Scripts that download and trim the NYC Open Data traffic speed dataset, and its table of road segments. |
| `paper/` | LaTeX source and figures of the 2023 paper. Before this, it existed only on Ankit's laptop. |

One change to `notebooks/compute_segment_curve.ipynb` was never committed to Shiva's repository.
It was found in the copy of the project folder in Ankit's NYU computing archive (`traffic.zip`),
and is committed here.

The code reads its data from fixed paths, such as `/scratch/ab9738/traffic/data/<city>/` and
`/home/shivar/Research/traffic/traffic_jams/data/`. Change these to wherever the data is unpacked.

## Data

The data is in the release [data-v1](../../releases/tag/data-v1). `SHA256SUMS.txt` there holds
a checksum for each file.

| File | What it holds |
|---|---|
| `nairobi_uber_speeds_2018-2019.tar.gz` (657 MB) | Uber Movement hourly speeds for 4,817 road segments in Nairobi, Jan 2018 – Dec 2019. Each segment is named by its OpenStreetMap ID. Also each segment's average speed for each hour of the day, and one file per segment. Original name: `segment-speeds-nairobi.tar.gz`. |
| `nycdot_feed_2014-11_to_2016-07.tar.gz` (411 MB) | Speed and travel time on 153 NYC DOT road segments, about once a minute, Nov 2014 – Jul 2016. Jerome White collected it from the NYC DOT feed. Ten CSV files with columns `node, speed, travel_time, as_of`. `node` is the segment's `id` in `nycdot_2014_2016/traffic_node.csv`. |
| `nycdot_open_data_toi_file_2M_rows.csv.gz` (21 MB) | The 2 million most recent rows, up to 13 Aug 2022, of the NYC Open Data dataset "DOT Traffic Speeds NBE". The thesis used it for two checks: how often a slowdown jam contains a sudden jam, and whether travel time falls as speed rises. The code calls it `toi_file.csv`. |

Jerome White's code, which collected the 2014–2016 feed and drew the NYC DOT plots, is in his
public repository [jerome-white/nyc-traffic](https://github.com/jerome-white/nyc-traffic). The
version used is commit `e5b4284`.

The Nairobi and 2014–2016 files came from Shiva Iyer's NYU home folder
(`Research/traffic/traffic_jams/data/Nairobi/` and `Research/traffic/jerome_data/`). The 2-million-row
file came from Ankit's NYU archive (`traffic.zip`).

## What could not be saved

- **Uber Movement speeds for New York City and São Paulo**, and **Uber travel times for Nairobi
  and São Paulo**. The code read them from `/scratch/ab9738/traffic/data/`. That was temporary
  storage on Greene, NYU's old computing cluster, and it has been wiped. The copy of that folder
  in `traffic.zip` has empty city folders. The search found no other copy: not in Ankit's NYU
  archive, Shiva's home folder, Ankit's current NYU storage, his laptop or Google Drive. With the
  service shut down, the files cannot be downloaded again. Some of the older code reads a local
  PostgreSQL database named `traffic`, so a copy may survive there.
- **The jam result files** (`jams_*.csv`, `speeds_*.csv`). They were in
  `/scratch/ab9738/traffic/traffic-jams-uber/results/`, in the same wiped storage.
- **Nairobi for Jan–Mar 2020.** The saved Nairobi file covers 2018–2019. The thesis describes Jan
  2018 – Mar 2020.

The saved outputs in `notebooks/jams_stats.ipynb` still show the plots made from the lost data.

Two 27 GB downloads of the NYC Open Data dataset (Oct 2021 and Aug 2022) were left out on
purpose. NYC Open Data still serves every row from 2017 on, as dataset
[i4gi-tjb9](https://data.cityofnewyork.us/Transportation/DOT-Traffic-Speeds-NBE/i4gi-tjb9).
`nycdot_open_data/pull.py` downloads it.

## Where each thesis result comes from

| Result | Code |
|---|---|
| NYC DOT segment map, reporting times, sudden jam frequency plots | `jerome-white/nyc-traffic` (`src/characterise/`), run on the 2014–2016 feed |
| Speeds s1 and s2, example speed distributions | `Speed_Plot.ipynb`, `Speed_Plot_Final.ipynb`, `scripts/compute_s1s2.py` |
| Slowdown jams compared with sudden jams, travel time against speed | `notebooks/dot_data_exploration.ipynb`, `notebooks/debug.ipynb`, run on the 2-million-row file |
| Jam statistics table, jam time and duration plots, speed distributions, travel time increase | `notebooks/jams_stats.ipynb`, `notebooks/process_speeds_and_jams.ipynb`, `scripts/compute_jams.py`. The saved plots match the thesis figures. |
| Estimated traffic curves | `notebooks/compute_segment_curve.ipynb` |
| Nairobi junction table and speed profiles | `Stats_New.ipynb`, `plot_jam_stats.py`, `plot_segment_phases_srcdest.py`, `segment_phases_src_dest3.py`. The junction maps are screenshots. |
| Traffic curve and speed-density figures | `scaled_plot.py`, `speed_density_plot.py` |
