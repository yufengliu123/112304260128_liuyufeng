# 机器学习实验仓库

## 学生信息
- **姓名**：刘昱锋
- **学号**：112304260128
- **班级**：数据1231
- **GitHub**：https://github.com/yufengliu123/112304260128_liuyufeng.git

---

## 实验列表

| 实验 | 名称 | 分数 | 日期 |
|------|------|------|------|
| 实验2 | Word2Vec情感分析 | AUC 0.95695 | 2026-04-21 |

---

## 目录结构

```
.
├── code/                           # 实验代码
│   ├── nlp_model.py               # 最终模型代码
│   ├── submission.csv             # 提交文件（二值预测）
│   └── submission_prob.csv        # 提交文件（概率预测）
├── report/                         # 实验报告
│   └── 实验2_Word2Vec情感分析_报告.md
├── results/                        # 实验结果
├── images/                         # 图片资源
│   └── kaggle_score.png            # Kaggle截图
├── data/                           # 数据文件
│   ├── labeledTrainData.tsv/
│   ├── testData.tsv/
│   └── unlabeledTrainData.tsv/
├── README.md                       # 本文件
├── setup_repo.bat                  # 仓库初始化脚本
├── commit_exp.bat                  # 实验提交脚本
└── git_push.bat                    # 推送脚本
```

---

## 快速开始

### 克隆仓库
```bash
git clone https://github.com/yufengliu123/112304260128_liuyufeng.git
cd 112304260128_liuyufeng
```

### 运行实验代码
```bash
python code/nlp_model.py
```

### 提交实验
```bash
commit_exp.bat
git_push.bat
```

---

## 实验2详情

### 任务
- **比赛**：Bag of Words Meets Bags of Popcorn (Kaggle)
- **任务**：IMDB电影评论情感分析（二分类）
- **评估指标**：AUC

### 方法
1. 文本预处理：去HTML、否定词处理、分词、去停用词、词形还原
2. Word2Vec训练：仅用无标签数据，Skip-gram，150维向量
3. 特征提取：Word2Vec均值池化 + TF-IDF n-gram
4. 分类器：Logistic Regression

### 结果
- **Validation AUC**: 0.9577

---

## 课程要求

本仓库遵循以下GitHub实验管理规范：
- 每次实验后及时提交
- 提交信息写清楚实验内容和结果
- 保留完整实验过程，不覆盖历史版本
- 代码、报告、结果同步更新