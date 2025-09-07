#!/bin/sh

ocupacion_FS=$(df /home |awk 'NR>1 {print $5}' |sed 's/%//')
time=$(date +%Hh-%Mm_%d/%m)

if [ "$ocupacion_FS" -gt 80 ]; then
        echo "WARNING! Filesystem occupation is over 80%, current usage is $ocupacion_FS% at $time" |tee -a /var/log/homedir_usage.log
else
        echo "Your home directory is under 80% of usage, congrats! Current usage is $ocupacion_FS%"
fi
