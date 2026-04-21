#!/bin/bash
sshpass -p "J+65UCLh3F8f" ssh -p 44031 -o StrictHostKeyChecking=no root@connect.bjb2.seetacloud.com "tail -f /root/autodl-tmp/s6_output.log"
