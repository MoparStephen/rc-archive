#! /bin/bash

rm -f README.md

# path inside the repository, e.g. authors/Stephen
n=`git rev-parse --show-prefix | sed 's,/$,,'`

shopt -s nullglob nocaseglob

for i in *.xex ; do
    j="${i%.*}.png"

    i=`echo "$i" | sed 's/ /%20/g'`
    j=`echo "$j" | sed 's/ /%20/g'`

    echo '[![]('"$j"')]'"(https://github.com/ivop/rc-archive/raw/master/$n/$i)" >> README.md

done

