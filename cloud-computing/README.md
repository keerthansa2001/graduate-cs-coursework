# Cloud computing coursework

CEG 7380, Wright State University.

## Project 1: 3D nearest-neighbor search

A command-line exercise for finding the nearest other record to a selected coordinate in a CSV file using Euclidean distance.

```bash
bash cloud-computing/nearest_neighbor.sh cloud-computing/example.csv 1
# PointB 3.0
```

The public portfolio includes a sanitized copy of the original Bash script (which requires `bc` and `tput`) and a portable Bash/awk version using a fictional sample. The portable version avoids terminal-color/precision-tool dependencies, validates simple numeric CSV rows, and excludes the selected row by index instead of comparing names. It supports unquoted four-column CSV with a header and integer or decimal coordinates. This version has been tested locally; the original script passed shell syntax checking but could not be executed without `bc`.

## Project 3: Distributed TSP

See the standalone [Distributed TSP Optimization](https://github.com/keerthansa2001/distributed-tsp-optimization) repository for the historical distributed workflow and a tested portable simulation of its batch, merge and recovery architecture.
