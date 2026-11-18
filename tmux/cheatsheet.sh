#!/usr/bin/env sh

# Will parse cheatsheet.txt and each chapter ( ## Chapter ) will be added in front of it's section
# For example if you have 
# ## Chap 1
# cheat 1 | cheat 2
#
# ## Chap 2
# cheat 1 | cheat 3 
#
# and you fuzy-search cheat 1 it will filter both line and will not know it's chapter
# with this will also display it's chapter: 
#  Chap 1 | cheat 1 | cheat 2
#  Chap 2 | cheat 1 | cheat 3
awk -F' *[|] *' '
/^## /{s=substr($0,4); next}
/^#/||!NF{next}
{n++; sec[n]=s; d[n]=$1; k[n]=$2; if(length($1)>w) w=length($1)}
END{for(i=1;i<=n;i++) printf "%-10s | %-*s | %s\n", sec[i], w, d[i], k[i]}
' ~/.config/nvim/cheatsheet.txt | fzf --reverse  
