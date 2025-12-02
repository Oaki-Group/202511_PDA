# ES-LiR: Exhaustive Search with Linear Regression for Sparse Modeling

## Overview / 概要

This repository contains the implementation of ES-LiR (Exhaustive Search with Linear Regression), a method for exhaustive sparse modeling using linear regression with cross-validation. The method performs an exhaustive search over all possible combinations of explanatory variables to find the optimal sparse model.

このリポジトリには、ES-LiR（網羅的探索線形回帰）の実装が含まれています。これは、交差検証を用いた線形回帰による網羅的スパースモデリング手法です。この手法は、最適なスパースモデルを見つけるために、説明変数のすべての可能な組み合わせを網羅的に探索します。

## Files / ファイル構成

### Main Analysis / メイン解析
- **ES-LiR.ipynb** - Jupyter notebook for ES-LiR analysis / ES-LiR解析用Jupyterノートブック

### MATLAB Visualization / MATLAB可視化
- **MainScriptForWeightDiag_plot.m** - Main script for weight diagram plotting / ウェイトダイアグラムプロット用メインスクリプト
- **WeightedDiag_plot.m** - Function to plot weight diagrams / ウェイトダイアグラムプロット関数
- **get_coefficient_fromcsv.m** - Function to extract coefficients from CSV / CSVから係数を抽出する関数
- **get_sourcefile_name.m** - Function to read source data files / ソースデータファイル読み込み関数
- **redblue.m** - Red-blue diverging colormap function / 赤青発散カラーマップ関数

### Data Files / データファイル
- **Table_S1_guest_molecules.csv** - Guest molecule information (SMILES) / ゲスト分子情報（SMILES）
- **Table_S2_training_dataset.csv** - Training dataset with descriptors / 記述子付き訓練データセット
- **Table_S3_test_dataset.csv** - Test dataset with descriptors / 記述子付きテストデータセット
- **mol2_guest_molecules.zip** - MOL2 files for guest molecules / ゲスト分子のMOL2ファイル

## Requirements / 必要環境

### Python (for ES-LiR.ipynb)
- Python 3.11+
- numpy
- pandas
- matplotlib
- scikit-learn
- statsmodels
- tqdm
- openpyxl (for Excel file support / Excelファイルサポート用)

### MATLAB (for visualization)
- MATLAB R2018a or later / MATLAB R2018a以降

## Environment Setup / 環境構築

### Using Conda (Recommended) / Condaを使用（推奨）

1. Create the conda environment from the provided file:
   
   提供されたファイルからconda環境を作成します：
   ```bash
   conda env create -f environment.yml
   ```

2. Activate the environment:
   
   環境をアクティベートします：
   ```bash
   conda activate eslir
   ```

3. Launch Jupyter Notebook:
   
   Jupyter Notebookを起動します：
   ```bash
   jupyter notebook
   ```

### Updating the Environment / 環境の更新

If you need to update the environment after changes to `environment.yml`:

`environment.yml`の変更後に環境を更新する必要がある場合：
```bash
conda env update -f environment.yml
```

### Manual Installation / 手動インストール

If you prefer not to use the conda environment file:

conda環境ファイルを使用しない場合：
```bash
pip install numpy pandas matplotlib scikit-learn statsmodels tqdm openpyxl jupyter
```

## Usage / 使用方法

### ES-LiR Analysis / ES-LiR解析

1. Open `ES-LiR.ipynb` in Jupyter Notebook or JupyterLab
   
   `ES-LiR.ipynb`をJupyter NotebookまたはJupyterLabで開きます

2. Modify the data file path in the notebook to point to your dataset
   
   ノートブック内のデータファイルパスを自分のデータセットに変更します

3. Run all cells to perform exhaustive search and generate results
   
   すべてのセルを実行して網羅的探索を行い、結果を生成します

### Weight Diagram Visualization / ウェイトダイアグラム可視化

1. Run ES-LiR analysis first to generate coefficient files
   
   まずES-LiR解析を実行して係数ファイルを生成します

2. Open MATLAB and navigate to this directory
   
   MATLABを開き、このディレクトリに移動します

3. Run `MainScriptForWeightDiag_plot.m` to generate weight diagrams
   
   `MainScriptForWeightDiag_plot.m`を実行してウェイトダイアグラムを生成します

## Data Description / データ説明

### Descriptors (G1-G17) / 記述子（G1-G17）

The training and test datasets contain 17 molecular descriptors (G1-G17) and a target variable (Ttrs).

訓練データセットとテストデータセットには、17個の分子記述子（G1-G17）と目的変数（Ttrs）が含まれています。

### Target Variable / 目的変数

- **Ttrs** - Phase transition temperature / 相転移温度

## Output Files / 出力ファイル

The ES-LiR analysis generates the following output files:

ES-LiR解析は以下の出力ファイルを生成します：

- `*_sorted_intercept_weight_list.csv` - Sorted coefficients by CVE / CVEでソートされた係数
- `*_sorted_ind_list.csv` - Sorted indicator vectors / ソートされたインジケータベクトル
- `*_list_scores.csv` - Sorted CVE scores / ソートされたCVEスコア

## License / ライセンス

Please contact the authors for licensing information.

ライセンス情報については著者にお問い合わせください。

## Contact / 連絡先

For questions or issues, please open an issue in this repository.

質問や問題がある場合は、このリポジトリでissueを作成してください。
