#!/bin/bash
sshpass -p "J+65UCLh3F8f" ssh -p 44031 -o StrictHostKeyChecking=no root@connect.bjb2.seetacloud.com bash -s << 'EOF'
echo "=== /root/ 内容 ==="
ls -la /root/

echo ""
echo "=== /root/autodl-tmp/ 内容 ==="
ls -la /root/autodl-tmp/ 2>/dev/null || echo "(不存在)"

echo ""
echo "=== /root/autodl-fs/ 内容 ==="
ls -la /root/autodl-fs/ 2>/dev/null || echo "(不存在)"

echo ""
echo "=== 查找 train.csv (扩大搜索) ==="
find / -maxdepth 6 -name "train.csv" -type f 2>/dev/null

echo ""
echo "=== 查找 train_ims 目录 ==="
find / -maxdepth 6 -name "train_ims" -type d 2>/dev/null

echo ""
echo "=== 查找 .csv 文件 ==="
find /root -maxdepth 5 -name "*.csv" -type f 2>/dev/null | head -20

echo ""
echo "=== 查找 .py 文件 ==="
find /root -maxdepth 4 -name "*.py" -type f 2>/dev/null | head -20

echo ""
echo "=== 查找 .zip 文件 ==="
find /root -maxdepth 4 -name "*.zip" -type f 2>/dev/null | head -10

echo ""
echo "=== 磁盘使用 ==="
df -h | head -5
EOF
