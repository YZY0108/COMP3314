#!/bin/bash
S="root@connect.bjb2.seetacloud.com"
P="J+65UCLh3F8f"
PORT=44031
SSH="sshpass -p $P ssh -p $PORT -o StrictHostKeyChecking=no $S"
SCP="sshpass -p $P scp -P $PORT -o StrictHostKeyChecking=no"

echo "=== [1/3] 上传文件 ==="

FILE1=~/Desktop/3314_GP/upload_to_autodl_v2.zip
FILE2=~/Desktop/3314_GP/hku-comp3314-2026-spring-challenge/strategy6/run.py
SIZE1=$(du -h "$FILE1" | cut -f1)
echo "上传 data.zip ($SIZE1) ... 请等待，大约1-3分钟"
$SCP "$FILE1" $S:/root/autodl-tmp/data.zip &
PID=$!
while kill -0 $PID 2>/dev/null; do
    printf "."
    sleep 3
done
wait $PID
echo ""
echo "data.zip 上传完成 ✓"

echo "上传 run_s6.py ..."
$SCP "$FILE2" $S:/root/autodl-tmp/run_s6.py
echo "run_s6.py 上传完成 ✓"

echo ""
echo "=== [2/3] 解压 + 安装依赖 ==="
$SSH << 'EOF'
cd /root/autodl-tmp
if [ ! -d train_ims ]; then
  echo "解压中 ..."
  unzip -qo data.zip
  echo "解压完成: $(ls train_ims | wc -l) train + $(ls test_ims | wc -l) test"
else
  echo "数据已存在，跳过解压"
fi
pip install kymatio scipy -q 2>&1 | tail -2
echo "依赖 OK"
nvidia-smi --query-gpu=index,name,memory.free --format=csv,noheader
EOF

echo ""
echo "=== [3/3] 用 screen 启动训练 ==="
$SSH "cd /root/autodl-tmp && screen -dmS s6 bash -c 'python -u run_s6.py 2>&1 | tee s6_output.log' && echo '已启动 screen 会话 [s6]' && sleep 10 && head -30 s6_output.log"

echo ""
echo "=== 完成 ==="
echo "查看日志:  bash ~/Desktop/3314_GP/check_log.sh"
echo "下载结果:  bash ~/Desktop/3314_GP/download_result.sh"
