# History

## 2026-04-18

### [TAG:BOOTSTRAP] Repo 初始化

- 建立新 repo：`ota-unit-gain-buffer-mvp`
- 初始化 Git repository
- 將預設 branch 改為 `main`

### [TAG:SCOPE] 初始目標定義

- 專案第一階段目標不是直接做出高性能 OTA
- 優先驗證 `ngspice + Codex CLI + Linux` workflow 可穩定運作
- 採用 MVP 路線，先從可跑通的 simulation flow 開始，再逐步逼近 `OTA-based unit-gain buffer`

### [TAG:REFERENCES] 參考方向收斂

- `EEsizer / ota.cir`
  - 作為 OTA core 起點
- `opensrc_analog`
  - 作為完整 analog simulation flow 參考
- `Ubuntu Wiki ngspice voltage follower`
  - 作為最小 smoke test 範例

### [TAG:STRUCTURE] Repo 結構建立

- 建立 `docs/`
- 建立 `netlists/`
- 建立 `results/`
- 加入 `.gitignore`
- 在 `results/` 內加入 `.gitkeep`

### [TAG:DOCS] 文件建立

- 建立 `README.md`
  - 說明專案目標
  - 定義參考來源與工作順序
  - 定義目錄用途與環境需求
- 建立 `plan.md`
  - 將實作分成五個 phase
  - 明確列出每階段目標、工作項目與完成條件
- 建立 `history.md`
  - 用來記錄 repo 建置過程與後續決策

### [TAG:M1] 第一版 netlist 與腳本建立

- 建立 `netlists/smoke_voltage_follower.cir`
  - 作為最小 smoke test
- 建立 `netlists/ota_core.cir`
  - 作為 transistor-level OTA core 起點
- 建立 `netlists/ota_buffer_tb.cir`
  - 作為 closed-loop unit-gain buffer testbench 起點
- 建立 `scripts/run_ngspice.sh`
  - 統一 batch simulation 入口
- 更新 `README.md`
  - 補上 tag 規則
  - 補上 `history.md` 與 `scripts/` 說明
  - 記錄第一版腳本用法

### [TAG:M1] 本機驗證狀態

- 已嘗試執行 `scripts/run_ngspice.sh smoke`
- 本機目前缺少 `ngspice`
- 因此第一輪 batch simulation 尚未完成

### [TAG:BOOTSTRAP] 安裝阻塞與處理

- 已嘗試用 `apt-get` / `sudo` 安裝 `ngspice`
- 目前 session 無法互動輸入 `sudo` 密碼
- 新增 `scripts/install_ngspice_ubuntu.sh`
  - 供本機使用者在具備權限時執行

### [TAG:DOCS] 參考文件補充

- 建立 `docs/references.md`
  - 固定三個外部參考來源的用途
  - 明確定義後續匯入原則

### [TAG:NEXT] 下一步規劃

- 安裝 `ngspice`
- 驗證第一版 netlist 是否可在本機 `ngspice` 跑通
- 依模擬結果修正 netlist 與量測內容
- 視需要補上更明確的測試資料與參考連結整理
