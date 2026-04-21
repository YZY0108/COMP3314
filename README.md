# COMP3314 Spring Challenge 2026

HKU COMP3314 (Machine Learning) 课程小组项目 — [Kaggle 比赛](https://www.kaggle.com/competitions/hku-comp3314-2026-spring-challenge) 解决方案。
取得第三名
## 项目结构

```
3314_GP/
├── GPU_Version-2.ipynb              # 主训练 Notebook（GPU 版）
├── ScatNetLight-0.1/                # Scattering Network 参考实现（MATLAB）
├── strategy3_submission.csv         # 策略 3 提交文件
├── strategy4_K10000_submission.csv  # 策略 4，K=10000
├── strategy4_plus_submission.csv    # 策略 4+
├── strategy4_plus_v2_submission.csv # 策略 4+ v2
├── strategy5_submission.csv         # 策略 5
├── strategy7_submission.csv         # 策略 7
├── strategy7p_submission.csv        # 策略 7+
├── strategy8_submission.csv         # 策略 8
├── deploy_and_run.sh                # 部署到 AutoDL 服务器并运行
├── explore_server.sh                # 远程服务器探索脚本
├── check_log.sh                     # 查看训练日志
├── download_result.sh               # 从服务器下载结果
├── Dataset Description.docx         # 数据集说明
└── Overview.docx                    # 项目概览
```

## 数据集

比赛原始数据集 `hku-comp3314-2026-spring-challenge/`（约 19 GB）因体积过大 **未包含** 在仓库中，请自行从 [Kaggle 比赛页面](https://www.kaggle.com/competitions/hku-comp3314-2026-spring-challenge) 下载，并解压到项目根目录：

```bash
kaggle competitions download -c hku-comp3314-2026-spring-challenge
unzip hku-comp3314-2026-spring-challenge.zip -d hku-comp3314-2026-spring-challenge/
```

## 运行环境

- Python 3.10+
- PyTorch（建议带 CUDA，用于 GPU 训练）
- NumPy, Pandas, scikit-learn
- Jupyter Notebook

本地 CPU 可用于调试，完整训练建议在 GPU 服务器（如 AutoDL）上进行。

## 使用方式

### 本地 / Kaggle Notebook

直接打开 `GPU_Version-2.ipynb` 按顺序执行即可。

### 远程 GPU 服务器（AutoDL）

```bash
# 1. 部署代码并启动训练
bash deploy_and_run.sh

# 2. 查看训练日志
bash check_log.sh

# 3. 训练完成后下载结果
bash download_result.sh
```

## 策略说明

项目尝试了多种特征工程 + 模型组合，对应的提交文件命名为 `strategy<N>_submission.csv`：

| 文件 | 说明 |
|---|---|
| `strategy3_submission.csv` | 策略 3 |
| `strategy4_K10000_submission.csv` | 策略 4（K=10000 大词表） |
| `strategy4_plus_submission.csv` | 策略 4+（增强版） |
| `strategy4_plus_v2_submission.csv` | 策略 4+ 迭代 v2 |
| `strategy5_submission.csv` | 策略 5 |
| `strategy7_submission.csv` | 策略 7 |
| `strategy7p_submission.csv` | 策略 7+ |
| `strategy8_submission.csv` | 策略 8（当前最佳） |

## 参考

- [ScatNetLight](https://www.di.ens.fr/data/software/scatnet/) — Scattering Network 原实现
- HKU COMP3314 课程资料

## 团队

- [@YZY0108](https://github.com/YZY0108)

## License

本项目仅用于 HKU COMP3314 课程作业，请勿用于商业用途。
