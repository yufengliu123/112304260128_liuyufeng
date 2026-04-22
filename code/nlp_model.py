"""
Bag of Words Meets Bags of Popcorn - Final Model
Word2Vec + TF-IDF + Logistic Regression
Validation AUC: 0.9577
"""
import pandas as pd
import numpy as np
import re
from nltk.corpus import stopwords
from nltk.stem import WordNetLemmatizer
from gensim.models import Word2Vec
from sklearn.model_selection import train_test_split
from sklearn.linear_model import LogisticRegression
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.metrics import roc_auc_score
from sklearn.preprocessing import StandardScaler
import warnings
import os

warnings.filterwarnings('ignore')
# Get script directory
script_dir = os.path.dirname(os.path.abspath(__file__))
# Project root is two levels up from code/
project_root = os.path.dirname(os.path.dirname(script_dir))
# Data is in the original kaggle location (E:\kaggle)
data_root = r'E:\kaggle'
os.chdir(data_root)

print("Loading data...")
labeled_train = pd.read_csv('labeledTrainData.tsv/labeledTrainData.tsv', sep='\t', quoting=3)
test_data = pd.read_csv('testData.tsv/testData.tsv', sep='\t', quoting=3)
unlabeled_train = pd.read_csv('unlabeledTrainData.tsv/unlabeledTrainData.tsv', sep='\t', quoting=3)

# 预处理
stop_words = set(stopwords.words('english'))
stop_words.discard('not')
lemmatizer = WordNetLemmatizer()

def preprocess(text):
    text = re.sub(r'<.*?>', ' ', text)
    text = re.sub(r"n't", " not", text)
    text = re.sub(r'[^a-zA-Z]', ' ', text)
    text = text.lower()
    words = text.split()
    return [lemmatizer.lemmatize(w) for w in words if w not in stop_words]

def clean_text(text):
    text = re.sub(r'<.*?>', ' ', text)
    text = re.sub(r"n't", " not", text)
    text = re.sub(r'[^a-zA-Z\s]', ' ', text)
    return text.lower().strip()

print("Preprocessing...")
labeled_train['proc'] = labeled_train['review'].apply(preprocess)
labeled_train['clean'] = labeled_train['review'].apply(clean_text)
test_data['proc'] = test_data['review'].apply(preprocess)
test_data['clean'] = test_data['review'].apply(clean_text)
unlabeled_train['proc'] = unlabeled_train['review'].apply(preprocess)
unlabeled_train['clean'] = unlabeled_train['review'].apply(clean_text)

# Word2Vec只用无标签数据
print("Training Word2Vec on unlabeled data...")
w2v = Word2Vec(sentences=unlabeled_train['proc'].tolist(), vector_size=150, window=8,
               min_count=5, workers=4, sg=1, epochs=15, seed=42)
print(f"Vocab: {len(w2v.wv)}")

# W2V特征
def get_vec(words):
    vecs = [w2v.wv[w] for w in words if w in w2v.wv]
    return np.mean(vecs, axis=0) if vecs else np.zeros(150)

X_w2v_train = np.array([get_vec(w) for w in labeled_train['proc']])
X_w2v_test = np.array([get_vec(w) for w in test_data['proc']])

# TF-IDF
print("TF-IDF...")
tfidf = TfidfVectorizer(max_features=3000, ngram_range=(1,2), min_df=3, sublinear_tf=True)
all_clean = [x if pd.notna(x) else '' for x in labeled_train['clean'].tolist() + test_data['clean'].tolist()]
tfidf.fit(all_clean)

X_tfidf_train = tfidf.transform(labeled_train['clean'].fillna(''))
X_tfidf_test = tfidf.transform(test_data['clean'].fillna(''))

# 标准化W2V
scaler = StandardScaler()
X_w2v_train_s = scaler.fit_transform(X_w2v_train)
X_w2v_test_s = scaler.transform(X_w2v_test)

# 组合
X_train = np.hstack([X_w2v_train_s, X_tfidf_train.toarray()])
X_test = np.hstack([X_w2v_test_s, X_tfidf_test.toarray()])
y = labeled_train['sentiment'].values

print(f"Features: {X_train.shape[1]}")

# 验证
X_tr, X_val, y_tr, y_val = train_test_split(X_train, y, test_size=0.2, random_state=42)
lr = LogisticRegression(C=0.5, max_iter=1000, random_state=42)
lr.fit(X_tr, y_tr)
val_auc = roc_auc_score(y_val, lr.predict_proba(X_val)[:, 1])
print(f"Val AUC: {val_auc:.4f}")

# 全量训练
lr_full = LogisticRegression(C=0.5, max_iter=1000, random_state=42)
lr_full.fit(X_train, y)

test_proba = lr_full.predict_proba(X_test)[:, 1]

# Save submissions to results/ directory
results_dir = os.path.join(script_dir, '..', 'results')
os.makedirs(results_dir, exist_ok=True)
pd.DataFrame({'id': test_data['id'], 'sentiment': (test_proba >= 0.5).astype(int)}).to_csv(
    os.path.join(results_dir, 'submission.csv'), index=False, quoting=3)
pd.DataFrame({'id': test_data['id'], 'sentiment': test_proba}).to_csv(
    os.path.join(results_dir, 'submission_prob.csv'), index=False, quoting=3)
print("Saved: results/submission.csv, results/submission_prob.csv")