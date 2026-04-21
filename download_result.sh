#!/bin/bash
sshpass -p "J+65UCLh3F8f" scp -P 44031 -o StrictHostKeyChecking=no root@connect.bjb2.seetacloud.com:/root/autodl-tmp/submission.csv ~/Desktop/strategy6_submission.csv && echo "OK: ~/Desktop/strategy6_submission.csv" || echo "文件不存在，还在跑"
