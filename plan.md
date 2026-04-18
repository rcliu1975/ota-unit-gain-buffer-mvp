# Implementation Plan

## [TAG:M0] Phase 0: Repo Bootstrap

- 建立最小 repo 結構
- 定義 `README.md`、`plan.md`、`netlists/`、`results/`
- 確認所有後續輸出都可在 repo 內被追蹤或忽略

## [TAG:M1] Phase 1: Smoke Test Flow

目標：先證明 `ngspice + batch mode + Codex CLI` 可以穩定跑通。

工作項目：

- 找一個最小 `voltage follower` 範例
- 改寫成乾淨、可讀的 standalone netlist
- 加入：
  - `.op`
  - `.ac`
  - `.tran`
- 在 `.control` 內輸出：
  - DC operating point 摘要
  - AC gain 結果
  - transient 關鍵節點波形
- 把 log 寫進 `results/`

完成條件：

- `ngspice -b` 可成功執行
- 結果可由 CLI 自動重跑
- smoke test 的輸出格式固定，可供後續 parse

## [TAG:M2] Phase 2: OTA Core Import

目標：把最接近目標的 OTA netlist 拉進 repo 並跑起來。

工作項目：

- 選定 OTA 來源，以 `EEsizer ota.cir` 為第一優先
- 抽出最小 OTA core
- 明確標記：
  - 供應電壓
  - 偏壓節點
  - 輸入端
  - 輸出端
  - 負載條件
- 驗證修改下列參數後仍可模擬：
  - transistor 尺寸
  - bias current / bias voltage
  - load capacitance

完成條件：

- `ota_core.cir` 可獨立模擬
- 至少一組參數修改可成功重跑並看到結果變化

## [TAG:M3] Phase 3: Closed-Loop Buffer Testbench

目標：把 OTA 接成 unit-gain buffer 的最小閉環系統。

工作項目：

- 建立 `ota_buffer_tb.cir`
- 定義 unity feedback 連接
- 加入輸入 stimulus：
  - DC sweep 或 operating point
  - small-signal AC
  - transient step
- 針對輸出節點觀察：
  - tracking
  - stability
  - settling
  - slew tendency

完成條件：

- 可以成功跑 `.op`、`.ac`、`.tran`
- 閉環輸出可跟隨輸入
- 測試平台可穩定重複使用

## [TAG:M4] Phase 4: Measurement Automation

目標：把關鍵指標自動化，不靠人工目視判斷。

工作項目：

- 在 `.control` 內加入 `measure`
- 優先量測：
  - DC gain summary
  - unity-gain bandwidth
  - phase margin
  - rise / fall time
  - settling time
  - slew rate
- 統一輸出格式，方便 CLI 讀取

完成條件：

- batch log 內有固定格式的 measure 結果
- Codex CLI 可快速比對不同參數組合

## [TAG:M5] Phase 5: Architecture Upgrade

目標：從 MVP 向較實用的 OTA-based buffer 逼近。

工作項目：

- 參考 `opensrc_analog` 的兩級 OTA 架構
- 檢查補償方式與負載容忍度
- 視需要引入：
  - 第二級增益
  - Miller compensation
  - output buffer stage
- 重新驗證 closed-loop stability

完成條件：

- 比第一版 MVP 更穩定
- 在 unity-gain 配置下具可接受的 phase margin 與 transient response

## 執行原則

- 每一階段都先求「能跑」，再求「跑得漂亮」
- 每次只改少量參數，避免混淆因果
- 量測腳本與 netlist 優先保持簡單、可讀、可 batch 執行
- 優先建立可重現流程，再追求高性能指標

## 下一步

最先應完成的實作項目：

1. 補上 `netlists/smoke_voltage_follower.cir`
2. 補上 `netlists/ota_core.cir`
3. 補上 `netlists/ota_buffer_tb.cir`
4. 建立第一版 batch 執行與結果檢查流程
