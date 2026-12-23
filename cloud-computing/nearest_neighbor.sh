#!/usr/bin/env bash
# Portable variant of the course's 3D nearest-neighbor Bash exercise.
set -eu
if [[ $# -ne 2 || ! -f "$1" || ! "$2" =~ ^[1-9][0-9]*$ ]]; then
    echo "Usage: $0 coordinates.csv positive-row-index" >&2
    exit 2
fi
awk -F, -v target="$2" '
NR == 1 {
    if (NF != 4) {bad=1; exit 2}
    next
}
{
    sub(/\r$/, "", $4)
    if (NF != 4 || $1 == "" ||
        $2 !~ /^[-+]?[0-9]+([.][0-9]+)?$/ ||
        $3 !~ /^[-+]?[0-9]+([.][0-9]+)?$/ ||
        $4 !~ /^[-+]?[0-9]+([.][0-9]+)?$/) {bad=1; exit 2}
    n++; name[n]=$1; x[n]=$2; y[n]=$3; z[n]=$4
}
END {
    if (bad || target > n || n < 2) {print "Invalid CSV or row index" > "/dev/stderr"; exit 2}
    found=0
    for (i=1; i<=n; i++) {
        if (i==target) continue
        dx=x[i]-x[target]; dy=y[i]-y[target]; dz=z[i]-z[target]
        d=dx*dx+dy*dy+dz*dz
        if (!found || d<best) {best=d; winner=i; found=1}
    }
    printf "%s %.1f\n", name[winner], sqrt(best)
}' "$1"
