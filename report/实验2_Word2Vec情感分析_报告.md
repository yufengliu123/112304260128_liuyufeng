# 机器学习实验：基于 Word2Vec 的情感预测

## 1. 学生信息
- **姓名**：刘昱锋
- **学号**：112304260128
- **班级**：数据1231

> 注意：姓名和学号必须填写，否则本次实验提交无效。

---

## 2. 实验任务
本实验基于给定文本数据，使用 **Word2Vec 将文本转为向量特征**，再结合 **分类模型** 完成情感预测任务，并将结果提交到 Kaggle 平台进行评分。

本实验重点包括：
- 文本预处理
- Word2Vec 词向量训练或加载
- 句子向量表示
- 分类模型训练
- Kaggle 结果提交与分析

---

## 3. 比赛与提交信息
- **比赛名称**：Bag of Words Meets Bags of Popcorn (Word2Vec NLP Tutorial)
- **比赛链接**：https://www.kaggle.com/c/word2vec-nlp-tutorial
- **提交日期**：2026-04-21

- **GitHub 仓库地址**：https://github.com/yufengliu123/112304260128_liuyufeng
- **GitHub README 地址**：https://github.com/yufengliu123/112304260128_liuyufeng/blob/main/README.md

> 注意：GitHub 仓库首页或 README 页面中，必须能看到"姓名 + 学号"，否则无效。

---

## 4. Kaggle 成绩
请填写你最终提交到 Kaggle 的结果：

- **Public Score**：0.95695
- **Private Score**（如有）：0.95695
- **排名**（如能看到可填写）：（待填写）

---

## 5. Kaggle 截图
请在下方插入 Kaggle 提交结果截图，要求能清楚看到分数信息。

![Kaggle截图](./images/kaggle_score.png)

> 建议将截图保存在 `images` 文件夹中。  
> 截图文件名示例：`2023123456_张三_kaggle_score.png`

---

## 6. 实验方法说明

### （1）文本预处理
请说明你对文本做了哪些处理，例如：
- 分词
- 去停用词
- 去除标点或特殊符号
- 转小写

**我的做法：**
1. 去除HTML标签（如`<br />`）
2. 处理否定缩写（n't → not）
3. 去除非字母字符，保留空格
4. 转小写
5. 分词
6. 去停用词（保留否定词not）
7. 词形还原（Lemmatization）

---

### （2）Word2Vec 特征表示
请说明你如何使用 Word2Vec，例如：
- 是自己训练 Word2Vec，还是使用已有模型
- 词向量维度是多少
- 句子向量如何得到（平均、加权平均、池化等）

**我的做法：**
- **模型训练**：使用gensim库的Word2Vec，训练语料来自**无标签数据**（避免训练集过拟合）
- **模型参数**：
  - vector_size = 150（词向量维度）
  - window = 8（上下文窗口大小）
  - min_count = 5（最小词频阈值）
  - sg = 1（使用Skip-gram模型）
  - epochs = 15（训练轮数）
- **句子向量**：对句子中所有词的向量求**均值（Mean Pooling）**
- **TF-IDF加权**：额外添加TF-IDF特征（3000维n-gram）作为补充

---

### （3）分类模型
请说明你使用了什么分类模型，例如：
- Logistic Regression
- Random Forest
- SVM
- XGBoost

并说明最终采用了哪一个模型。

**我的做法：**
- **最终模型**：Logistic Regression
- **参数**：C=0.5（正则化强度），max_iter=1000
- **特征组合**：Word2Vec均值向量(150维) + TF-IDF特征(3000维) = 3150维特征
- **特征标准化**：使用StandardScaler对Word2Vec特征进行标准化

---

## 7. 实验流程
请简要说明你的实验流程。

示例：
1. 读取训练集和测试集
2. 对文本进行预处理
3. 训练或加载 Word2Vec 模型
4. 将每条文本表示为句向量
5. 用训练集训练分类器
6. 在测试集上预测结果
7. 生成 submission 文件并提交 Kaggle

**我的实验流程：**
1. 读取数据：labeledTrainData.tsv（25000条）、testData.tsv（25000条）、unlabeledTrainData.tsv
2. 文本预处理：去HTML标签、处理否定词、小写化、分词、去停用词、词形还原
3. 训练Word2Vec：仅使用unlabeledTrainData训练（50000条无标签语料），vocab=35230
4. 特征提取：
   - Word2Vec均值池化：每句话 = 词向量均值
   - TF-IDF特征：n-gram (1,2)，max_features=3000
5. 特征组合与标准化
6. 划分训练集/验证集（80%/20%）
7. 训练Logistic Regression
8. 验证集评估：AUC = 0.9577
9. 全量训练数据训练最终模型
10. 生成submission文件并提交Kaggle

---

## 8. 文件说明
请说明仓库中各文件或文件夹的作用。

示例：
- `data/`：存放数据文件
- `src/`：存放源代码
- `notebooks/`：存放实验 notebook
- `images/`：存放 README 中使用的图片
- `submission/`：存放提交文件

**我的项目结构：**
```text
project/
├─ labeledTrainData.tsv/      # 训练数据（含标签）
├─ testData.tsv/              # 测试数据
├─ unlabeledTrainData.tsv/    # 无标签数据（用于Word2Vec训练）
├─ nlp_v5.py                  # 最终模型代码
├─ submission_v5.csv          # 提交文件（二值预测）
├─ submission_v5_prob.csv     # 提交文件（概率预测）
└─ README.md                  # 实验报告
```

---

## 9. 实验结果与分析

### 本地验证结果
- **Validation AUC**：0.9577

### 关键发现
1. **避免过拟合**：Word2Vec只在无标签数据上训练，可以避免训练集过拟合，提升泛化能力
2. **特征组合**：Word2Vec语义特征 + TF-IDF统计特征组合效果更好
3. **模型选择**：Logistic Regression比Random Forest在文本分类任务上更稳定

### 问题与解决
- **问题**：本地验证AUC高但Kaggle分数低
- **原因**：模型在训练数据上过拟合
- **解决**：Word2Vec仅使用无标签数据训练，添加TF-IDF特征增强泛化能力

---

## 10. 核心代码

```python
# Word2Vec训练（关键：只用无标签数据）
from gensim.models import Word2Vec

w2v = Word2Vec(
    sentences=unlabeled_train['proc'].tolist(),  # 只用无标签数据
    vector_size=150,
    window=8,
    min_count=5,
    workers=4,
    sg=1,  # Skip-gram
    epochs=15,
    seed=42
)

# 句子向量：均值池化
def get_vec(words):
    vecs = [w2v.wv[w] for w in words if w in w2v.wv]
    return np.mean(vecs, axis=0) if vecs else np.zeros(150)

# 分类器
from sklearn.linear_model import LogisticRegression

lr = LogisticRegression(C=0.5, max_iter=1000, random_state=42)
lr.fit(X_train, y_train)

# 评估
from sklearn.metrics import roc_auc_score
val_auc = roc_auc_score(y_val, lr.predict_proba(X_val)[:, 1])
print(f"Validation AUC: {val_auc:.4f}")
```

---

## 11. GitHub 实验管理记录

### 本次实验提交信息
- **提交日期**：2026-04-21
- **提交说明**：exp2: Word2Vec情感分析 - AUC 0.9577
- **主要变更**：
  - 新增代码：nlp_v5.py
  - 新增报告：README.md
  - 新增结果：submission_v5.csv

### 历史版本记录
| 日期 | 版本 | 说明 | 分数 |
|------|------|------|------|
| 2026-04-21 | v5 | Word2Vec + TF-IDF + LogReg | 0.9577 |
| 2026-04-21 | v3 | TF-IDF加权 + 特征组合 | 0.9519 |
| 2026-04-21 | v2 | Word2Vec均值 + LogReg | 0.9466 |

---

## 12. 后续改进方向

1. 尝试 Doc2Vec 获取更好的文档级别向量
2. 使用 NBSVM（Naive Bayes SVM）替代纯Logistic Regression
3. 增加 Word2Vec 训练轮数或使用预训练词向量（如Google News Word2Vec）
4. 尝试集成学习：Bag-of-Words + Word2Vec + Doc2Vec 多模型融合