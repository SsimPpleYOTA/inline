#!/bin/bash

ssh -f -N -L 10014:10.255.111.14:80 simpleyota@10.147.1.26
ssh -f -N -L 10202:10.255.111.202:22 simpleyota@10.147.1.26
ssh -f -N -L 10215:10.255.111.215:80 simpleyota@10.147.1.26
ssh -f -N -L 10206:10.255.111.206:444 simpleyota@10.147.1.26
ssh -f -N -L 10114:10.255.111.14:22 simpleyota@10.147.1.26
ssh -f -N -L 10200:172.18.26.200:80 mail-server
ssh -f -N -L 10222:172.18.26.200:22 mail-server
ssh -f -N -L 10111:172.18.30.11:8080 mail-server
