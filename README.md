# Sudden traffic jams

Code, data and paper source for the sudden traffic jams project. It is the "Sudden traffic
jams" chapter of Ankit Bhardwaj's thesis and the 2023 paper "Understanding Sudden Traffic Jams:
From Emergence to Impact". The authors are Ankit Bhardwaj, Shiva R. Iyer, Sriram Ramesh, Jerome
White and Lakshminarayanan Subramanian.

The repository is private. The Uber Movement data was shared under Uber's non-commercial terms.

## What is in the repository

| Folder | What it holds |
|---|---|
| Top level, `notebooks/`, `scripts/` | The analysis code. It comes from Shiva Iyer's public repository [shivariyer/traffic-jams-uber](https://github.com/shivariyer/traffic-jams-uber), with its history kept. |
| `dataprep/` | Small prepared Nairobi tables, from the same repository. |
| `nycdot_2014_2016/` | The script that exported the 2014–2016 NYC DOT feed from its database, and two tables naming the 153 road links. |
| `nycdot_open_data/` | Scripts that download and trim the NYC Open Data traffic speed dataset, and its table of road links. |
| `paper/` | LaTeX source and figures of the 2023 paper. Before this, it existed only on Ankit's laptop. |

One notebook change, in `notebooks/compute_segment_curve.ipynb`, was never committed upstream.
It was found in the NYU archive copy and is committed here.

The code reads its data from fixed paths, such as `/scratch/ab9738/traffic/data/<city>/` and
`/home/shivar/Research/traffic/traffic_jams/data/`. Change these to wherever the data is unpacked.

## Data

The data is in the release [data-v1](../../releases/tag/data-v1). `SHA256SUMS.txt` there holds
a checksum for each file.

| File | What it holds |
|---|---|
| `nairobi_uber_speeds_2018-2019.tar.gz` (657 MB) | Uber Movement hourly speeds for 4,817 Nairobi road segments, Jan 2018 – Dec 2019. A segment is one OpenStreetMap way. It also holds each segment's average day and one file per segment. Original name: `segment-speeds-nairobi.tar.gz`. |
| `nycdot_feed_2014-11_to_2016-07.tar.gz` (411 MB) | Speed and travel time for 153 NYC DOT road links, about once a minute, Nov 2014 – Jul 2016. Jerome White collected it by polling the NYC DOT feed. Ten CSV files with columns `node, speed, travel_time, as_of`; `node` is the `id` in `nycdot_2014_2016/traffic_node.csv`. |
| `nycdot_open_data_toi_file_2M_rows.csv.gz` (21 MB) | The 2 million most recent rows, up to 13 Aug 2022, of the NYC Open Data dataset "DOT Traffic Speeds NBE". This is the exact input of the hourly-resolution and travel-time checks. Original name: `toi_file.csv`. |
| `jerome-white_nyc-traffic_e5b42841dc9b.tar.gz` | A copy of Jerome White's public repository [jerome-white/nyc-traffic](https://github.com/jerome-white/nyc-traffic) at commit `e5b4284`. It collected the 2014–2016 feed and drew the NYC DOT plots. The copy is kept in case that repository disappears. |

The Nairobi and 2014–2016 files came from Shiva Iyer's NYU home folder
(`Research/traffic/traffic_jams/data/Nairobi/` and `Research/traffic/jerome_data/`). The toi file
came from Ankit's NYU archive (`traffic.zip`).

## What could not be saved

- **Uber Movement speeds for New York City and São Paulo**, and **Uber travel times for Nairobi
  and São Paulo**. The code read them from `/scratch/ab9738/traffic/data/` on Greene, NYU's old
  cluster. That folder was purged, and its archived copy has empty city folders. The search found
  no other copy: not in the NYU archive, Shiva's home folder, current scratch, Ankit's laptop or
  Google Drive. Uber has shut down Movement, so the files cannot be downloaded again. Some of the
  older code reads a local PostgreSQL database named `traffic`, so a copy may survive there.
- **The jam result files** (`results/jams_*.csv`, `results/speeds_*.csv`). They were in the same
  purged folder.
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
| NYC DOT segment map, reporting times, jam frequency plots | `jerome-white/nyc-traffic` (`src/characterise/`), run on the 2014–2016 feed |
| Speed breakpoints s1 and s2, example speed distributions | `Speed_Plot.ipynb`, `Speed_Plot_Final.ipynb`, `scripts/compute_s1s2.py` |
| Hourly jams compared with sudden jams, travel time against speed | `notebooks/dot_data_exploration.ipynb`, `notebooks/debug.ipynb`, run on the toi file |
| Jam statistics table, jam time and duration plots, speed distributions, travel time increase | `notebooks/jams_stats.ipynb`, `notebooks/process_speeds_and_jams.ipynb`, `scripts/compute_jams.py`. The saved plots match the thesis figures. |
| Estimated traffic curves | `notebooks/compute_segment_curve.ipynb` |
| Nairobi junction table and speed profiles | `Stats_New.ipynb`, `plot_jam_stats.py`, `plot_segment_phases_srcdest.py`, `segment_phases_src_dest3.py`. The junction maps are screenshots. |
| Traffic curve and speed-density figures | `scaled_plot.py`, `speed_density_plot.py` |
