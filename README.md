# OTA Unit-Gain Buffer MVP

這個 repo 的目標不是一開始就做出很強的 OTA，而是先把 `ngspice + Codex CLI + Linux` 的自動化 workflow 跑通，並且收斂出一個可逐步演進的 `OTA-based unit-gain buffer` MVP。

目前採用的策略是把三類現成資源拆開使用：

- `unity-gain buffer / voltage follower` 範例：先當 smoke test，驗證 batch flow 可跑。
- `OTA / op-amp netlist` 範例：當 OTA core 起點，驗證可修改與重跑。
- `完整 OTA 專案 flow`：當後續 stability、UGB、transient 驗證的參考架構。

## Repo 目標

- 在 Linux 上用 `ngspice` 跑通 `.op`、`.ac`、`.tran`
- 讓 Codex CLI 可以直接修改 netlist、重跑模擬、比對結果
- 建立一個最小可行的 closed-loop buffer testbench
- 為後續 phase margin、UGB、settling、slew 評估預留結構

## Tag 規則

- `TAG:BOOTSTRAP`
  - repo 初始化與基本設定
- `TAG:SCOPE`
  - 專案範圍與第一階段目標
- `TAG:REFERENCES`
  - 外部參考來源與採用理由
- `TAG:STRUCTURE`
  - repo 目錄與檔案結構變更
- `TAG:DOCS`
  - 文件建立與文件重大更新
- `TAG:NEXT`
  - 明確的下一步工作項目
- `TAG:M0` 到 `TAG:M5`
  - 對應 [`plan.md`](/home/roger/WorkSpace/ota-unit-gain-buffer-mvp/plan.md) 的 milestone / phase

## 參考來源

- `EEsizer / ota.cir`
  - 用途：OTA core 起點
  - 原因：明確提到 `5 transistor OTA with buffer output`
- `opensrc_analog`
  - 用途：完整 `xschem + ngspice` 類比 flow 參考
  - 原因：適合對照 AC / transient / stability 檢查流程
- `Ubuntu Wiki ngspice voltage follower`
  - 用途：最小 smoke test
  - 原因：先證明 unit-gain buffer 的 batch simulation 流程可自動化

## 建議工作順序

1. 先把 voltage follower 範例跑通，確認 `ngspice` 安裝與 batch flow 正常。
2. 匯入 OTA netlist，確認可以修改尺寸、偏壓或負載後重跑。
3. 建立 closed-loop buffer testbench，加入 `.op`、`.ac`、`.tran`。
4. 在 `.control` 內加入 `measure`，自動擷取 gain、UGB、phase margin、settling、slew。
5. 再參考兩級 OTA 架構，把 MVP 往可用的 unit-gain buffer 推進。

## 目錄結構

```text
.
├── README.md
├── history.md
├── plan.md
├── docs/
├── scripts/
├── netlists/
└── results/
```

- `docs/`
  - 放參考連結整理、量測定義、設計假設
- `netlists/`
  - 放 smoke test、OTA core、closed-loop testbench
- `results/`
  - 放 batch simulation 輸出、量測結果、波形資料
- `history.md`
  - 記錄過程，並對重要節點加 tag
- `scripts/`
  - 放與本 repo workflow 直接相關的輔助腳本

目前 `docs/` 內已加入：

- [`docs/references.md`](/home/roger/WorkSpace/ota-unit-gain-buffer-mvp/docs/references.md)
  - 固定三個外部參考來源的用途與匯入原則

## 第一版建議內容

建議先建立三個 netlist：

- `netlists/smoke_voltage_follower.cir`
  - 最小 unit-gain buffer 測試
- `netlists/ota_core.cir`
  - 從 OTA 範例抽出的核心電路
- `netlists/ota_buffer_tb.cir`
  - 把 OTA 接成 closed-loop buffer 的 testbench

目前 repo 已放入這三個第一版檔案，先服務 smoke test 與 MVP 驗證。

## 環境需求

- Linux
- `ngspice`
- `git`
- `Codex CLI`

## 起始需要協助的事項

以下事項需要使用者先提供或先完成，repo 才能順利進入 batch simulation 階段：

- 安裝 `ngspice`
  - 目前這台機器尚未安裝 `ngspice`
  - 若需要 `sudo` 密碼，需由使用者親自輸入
- 確認 `Codex CLI` 可正常使用
  - 至少能執行 `codex --help`
- 決定外部 reference 的實際 clone 位置
  - 例如是否要另外建立 `references/` 工作區
- 若後續要導入真實 PDK / model card
  - 需由使用者決定來源與授權邊界

## 過程中可能需要介入的情況

以下情況通常需要使用者介入確認，不應自動假設：

- 需要 `sudo` 或其他系統權限時
  - 例如安裝 `ngspice`、系統套件、EDA 相關依賴
- 要選定正式採用哪個外部 OTA reference 時
  - 雖然目前以 `EEsizer / ota.cir` 為第一優先
  - 但正式匯入時仍可能需要你決定版本或來源
- 要引入外部模型、PDK、專有資料時
  - 這涉及授權、相容性、可公開程度
- 當 netlist 模擬失敗且有多種合理修法時
  - 例如要優先修正模型、偏壓、補償、還是 testbench 定義
- 當目標從 workflow 驗證切換成性能優化時
  - 需要你明確決定優先指標
  - 例如 `phase margin`、`UGB`、`settling time`、`power`、`slew rate`

Ubuntu / Debian 可先用：

```bash
sudo apt update
sudo apt install -y ngspice git
```

確認版本：

```bash
ngspice -v
git --version
codex --help
```

## 建議使用方式

1. 先把外部參考 repo clone 到工作目錄外或另外的參考資料夾。
2. 手動挑出最小可用 netlist，整理後放進 `netlists/`。
3. 用 Codex CLI 做這些循環：
   - 修改 netlist
   - 執行 `ngspice -b`
   - 讀取 log / measure 結果
   - 根據結果再調整 testbench 或參數

## 目前建議你先做的事

如果你要把這個 repo 推到可驗證狀態，建議先完成這三步：

1. 執行 `scripts/install_ngspice_ubuntu.sh`
2. 執行 `scripts/run_ngspice.sh smoke`
3. 把你要正式採用的外部 reference repo / netlist 來源定下來

典型 batch 指令會是：

```bash
ngspice -b -o results/smoke_voltage_follower.log netlists/smoke_voltage_follower.cir
ngspice -b -o results/ota_core.log netlists/ota_core.cir
ngspice -b -o results/ota_buffer_tb.log netlists/ota_buffer_tb.cir
```

也可以使用 repo 內腳本：

```bash
scripts/run_ngspice.sh smoke
scripts/run_ngspice.sh ota_core
scripts/run_ngspice.sh ota_buffer
```

若本機尚未安裝 `ngspice`，可先執行：

```bash
scripts/install_ngspice_ubuntu.sh
```

## 內建腳本

- `scripts/run_ngspice.sh`
  - 統一執行三個第一版 netlist
  - 自動把 log 寫到 `results/`
  - 用法：`scripts/run_ngspice.sh <smoke|ota_core|ota_buffer>`
- `scripts/install_ngspice_ubuntu.sh`
  - 針對 Ubuntu / Debian 安裝 `ngspice`
  - 若不是 root，會透過 `sudo` 安裝
  - 用法：`scripts/install_ngspice_ubuntu.sh`
- `scripts/install_waveform_viewer_ubuntu.sh`
  - 針對 Ubuntu / Debian 安裝 waveform viewer
  - 目前預設安裝 `gtkwave`
  - 用法：`scripts/install_waveform_viewer_ubuntu.sh`

## 近期里程碑

- M0：完成 `ngspice` smoke test
- M1：完成 OTA core 匯入與重跑
- M2：完成 closed-loop buffer testbench
- M3：完成自動量測與結果整理
- M4：完成第一輪穩定度與 transient 行為調整

## 備註

這個 repo 先優先服務 workflow 驗證，而不是追求最佳電路性能。只要能穩定完成「修改 netlist -> 跑模擬 -> 回收量測結果 -> 再調整」這個閉環，就算達成第一階段目標。

歷程與重要決策請見 [`history.md`](/home/roger/WorkSpace/ota-unit-gain-buffer-mvp/history.md)。

目前狀態補充：

- 第一版 netlist 與執行腳本已建立
- `ngspice` 已安裝，第一輪 batch simulation 已完成
- `smoke_voltage_follower.cir` 可正常執行
- `ota_core.cir` 可正常執行
- `ota_buffer_tb.cir` 已修正浮接偏壓問題，現在可完成 `.op`、`.ac`、`.tran`
- 目前 `ota_buffer_tb.cir` 仍屬 MVP 狀態
  - DC tracking 尚有誤差
  - 閉環增益尚未逼近理想 `0 dB`
  - 後續仍需做尺寸、偏壓、補償與負載調整
- 已提供 Ubuntu / Debian 安裝腳本，供新環境 bootstrap 使用
