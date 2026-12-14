# Codex execution-planning-rules

Codex 專用的個人工作規則插件：評估是否切換 session、模型與推理強度，並在需要使用者決定時，優先使用目前介面提供的互動選擇工具。依介面與可用工具，卡片不一定出現；選擇本身不會自動切換設定。

## 安裝

1. 在可存取此私人 GitHub repo 的電腦登入 GitHub，並執行：

   ```sh
   codex plugin marketplace add zyzdev/codex-rules
   ```

2. 重新啟動 ChatGPT 桌面 app，在 Plugins Directory 選擇 `zyzdev Codex Rules`，安裝 `execution-planning-rules`。
3. 在 Codex CLI 輸入 `/hooks`，審查並信任這個插件的 SessionStart hook；有變更時需要重新審查。重開 session 生效。
4. 測試：新開 session，詢問「我的 session 是否載入 execution-planning-rules 的 Codex 工作規則？」接著請它針對多階段任務評估設定。

這是指令而非強制程式：互動卡片、模型切換、用量與 context 資訊皆取決於介面及工具是否提供，且仍受更高優先級指令約束。SessionStart hook 在本機支援插件 hook 的環境運作；不保證雲端 session 或所有 ChatGPT 介面都會執行。

## 更新

```sh
codex plugin marketplace upgrade zyzdev-codex-rules
```

更新後重新啟動桌面 app，檢查插件安裝狀態與 `/hooks` 信任狀態，並開啟新 session。

## 來源

規則改寫自 [claude-rules](https://github.com/zyzdev/claude-rules)，使用 Codex 插件 marketplace 與 SessionStart hook 格式。
