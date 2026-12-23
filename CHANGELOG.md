# Changelog

All notable changes to the **Candlestick Pattern & Technical Indicator Analysis (stock-kline-spot)** project will be documented in this file.

## [v1.5.0] - 2026-12-23

### 🚀 Core Platform Integration & Modern TA-Lib Upgrade
- **核心平台反哺整合**：本專案 61 種標準 TA-Lib K 線蠟燭圖形態辨識引擎已正式整合進 [`stock-underdog-ml`](https://stockdata.david888.com/)（`GET /api/v1/market/patterns/{ticker}` 與 `/api/v1/market/patterns/catalog`）。
- **升級至 `TA-Lib >= 0.8.4` 官方靜態連結預編譯 Wheel (`Dockerfile`, `requirements.txt`)**：升級基礎映像至 `python:3.12-slim`，徹底移除舊版 `ta-lib-0.4.0` C 原始碼編譯步驟，大幅縮短 Docker 建置時間與映像體積；同步升級至 `numpy>=2.0.0` 與 `yfinance>=1.0.0`。
- **清理冗餘舊檔**：移除根目錄歷史備份檔 `app copy.py`、`app copy 2.py`、`app20250224.py`。

---

## [v1.4.0] - 2026-08-11

### 🚀 Features & Infrastructure
- **GitHub Actions Automated CI/CD**: Added `.github/workflows/docker-publish.yml` to automatically build and push Docker images to Docker Hub (`tbdavid2019/stock-kline-spot:latest` and commit tags) on push to `main`.
- **Automated Secrets Configuration**: Integrated Docker Hub authentication via GitHub Secrets (`DOCKERHUB_USERNAME` and `DOCKERHUB_TOKEN`).

### ⚡ Performance & Docker Optimization
- **Modernized Base Image**: Upgraded Docker base image from `continuumio/miniconda3` to official lightweight `python:3.11-slim`.
- **TA-Lib C Library Compilation**: Compiled TA-Lib 0.4.0 C library from source, eliminating previous Python 3.10 and NumPy 1.23.5 version locks.
- **Docker Layer Caching**: Restructured `Dockerfile` to leverage layer caching for faster builds.

### 🛠️ Bug Fixes & Package Upgrades
- **Dependencies Upgrade**: Updated `requirements.txt` to support modern releases: `yfinance>=0.2.40`, `ta-lib`, `gradio>=4.0.0`, `pandas>=2.0.0`, `plotly>=5.18.0`, `numpy>=1.26.0`.
- **Robust yfinance Parsing**: Fixed `fetch_stock_data` in `app.py` to flexibly handle multi-index column level variations in newer `yfinance` releases.
- **Repository Cleanup**: Updated `.dockerignore` and `.gitignore` to prevent transient/temporary files from cluttering builds.

---

## [v1.3.0] - 2025-02-24

### Added
- Support for customizable technical indicators (MACD, RSI, BBANDS) and volume subplot.
- Script for auto-updating `yfinance` (`auto_update_yfinance.sh`).
