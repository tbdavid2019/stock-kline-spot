# 蠟燭圖形態辨識工具 DAVID888

> [!NOTE]
> **核心平台整合公告**：本工具的 61 種標準 TA-Lib K 線蠟燭形態辨識引擎已正式反哺整合至核心量化平台 **[888 Stock Quant Platform (`stockdata.david888.com`)](https://stockdata.david888.com/)**（API：`GET /api/v1/market/patterns/{ticker}` 與 `/api/v1/market/patterns/catalog`）。本倉庫保留為輕量獨立 Gradio 視覺化工具，並已升級至官方靜態連結 wheel **`TA-Lib >= 0.8.4`**（免編譯 C 原始碼）。

此工具透過 `yfinance` 提取股票數據，並使用 `TA-Lib` 識別股票的蠟燭圖形態，生成詳細的結果，包括圖表和檢測到的形態列表。

---

## 功能
1. 支援多種股票市場數據，包括美股和台股。
2. 自動辨識常見蠟燭圖形態（如晨星、三白兵等）。
3. 可視化的 K 線圖與成交量圖，並標註檢測到的形態。
4. 支援選擇特定的形態類型（看漲形態、看跌形態）。
5. 將分析結果匯出為 CSV 檔案供下載。

---

## 安裝指引

### 使用 Docker 啟動
該工具已上傳到 Docker Hub，無需手動安裝 Python 環境，您可以通過以下方式啟動：
1. 拉取 Docker 鏡像：
   ```bash
   docker pull tbdavid2019/stock-kline-spot
	```
2.	啟動容器：
```
docker run -p 5678:5678 --name stock-kline-spot tbdavid2019/stock-kline-spot
```

3.	在瀏覽器中打開 http://localhost:5678 即可訪問工具界面。


手動安裝（非 Docker 用戶）

1.	安裝必要的 Python 套件：
```
pip install yfinance ta-lib pandas gradio plotly numpy
```
	注意：在安裝 TA-Lib 前，請確保已安裝 TA-Lib 的系統庫。具體指引請參考 TA-Lib 官方網站。

2.	執行程式：
```
python app.py
```

使用方法

功能介面
	1.	輸入股票代碼：如 AAPL 或 2330.TW。
	2.	選擇分析的時間範圍：1 個月至 1 年。
	3.	選擇蠟燭圖形態類型：看漲形態或看跌形態。
	4.	調整信號強度篩選：預設為 0（顯示所有檢測到的形態）。
	5.	點擊 Submit 按鈕：檢視分析結果。

功能說明
	•	K 線圖與成交量圖：顯示股票的價格走勢與成交量，並標註檢測到的形態位置。
	•	形態檢測表格：詳細列出檢測到的形態，並顯示每個形態的信號強度。
	•	下載結果：將檢測結果匯出為 CSV 檔案供後續分析。

範例

1. 輸入股票代碼與設定
	•	股票代碼：2330.TW
	•	時間範圍：6 個月
	•	選擇形態類型：看漲形態
	•	信號強度：20

2. 輸出結果
	1.	K 線圖：包含成交量和檢測到的形態標記。
	2.	表格：檢測到的形態及其出現的時間與信號強度。
	3.	匯出：下載分析結果的 CSV 檔案。

支援

如有任何問題或建議，請通過 GitHub Issues 與我們聯繫。

---