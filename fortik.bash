#!/bin/bash
#sudo openfortivpn --config /home/nikita/projects/inline/fortik/green
nohup openfortivpn --config /Users/nikita/projects/scripts/fortik/green > /dev/null 2>&1 &
nohup openfortivpn --config /Users/nikita/projects/scripts/fortik/lab > /dev/null 2>&1 &
