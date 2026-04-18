# Reference Shortlist

這份文件整理目前 repo 採用的外部參考方向，目的是讓後續 clone、摘取 netlist、建立 testbench 時有固定依據。

## [TAG:REFERENCES] 第一優先：EEsizer / ota.cir

用途：

- 作為 OTA core 起點
- 觀察 `5 transistor OTA with buffer output` 的 netlist 形式
- 作為後續 `ota_core.cir` 與 `ota_buffer_tb.cir` 的結構參考

選用原因：

- 最接近目前 MVP 目標
- 是可讀、可拆解的 SPICE deck 類型
- 適合後續做偏壓、尺寸、負載的參數化修改

建議使用方式：

- 先抽最小 OTA core
- 再拆出適合 closed-loop buffer 測試的接法
- 不直接複製整包 flow，先保留最小可執行子集

## [TAG:REFERENCES] 第二優先：opensrc_analog

用途：

- 作為完整 analog flow 參考
- 對照 `DC / AC / transient` simulation 結構
- 參考兩級 OTA 與 stability 檢查方式

選用原因：

- 比單一 netlist 更接近真實設計流程
- 適合後續從 MVP 升級到較完整架構

建議使用方式：

- 優先讀它的 simulation flow
- 不急著整包搬入
- 把有價值的 testbench / measure 結構轉譯到本 repo

## [TAG:REFERENCES] 第三優先：Ubuntu Wiki ngspice voltage follower

用途：

- 作為 smoke test 模板
- 驗證 `unit-gain buffer + batch simulation + plotting / measure`

選用原因：

- 最適合先打通 workflow
- 不需要先解決 transistor-level OTA 的細節

建議使用方式：

- 先照它的最小閉環概念跑通
- 再把核心替換成 OTA

## 匯入原則

- 先求可執行，不求一次到位
- 每次只引入一個明確目的的片段
- 先保留原始 reference 名稱與用途，避免來源混淆
- 若後續正式 clone 外部 repo，建議把 clone 路徑與 commit 記錄進 `history.md`
