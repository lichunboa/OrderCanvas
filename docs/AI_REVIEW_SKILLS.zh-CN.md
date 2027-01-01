# OrderCanvas AI 复盘指南 — MCP AI 助手与标准模板导入导出

## 一、连接 AI 助手（MCP · 推荐）
OrderCanvas 桌面中心（`v4.7.2+`）内置局域网 HTTP 与本机 Stdio MCP 服务，并已直接集成到 **交易工作台设置 → AI 复盘**：
- **5 项实时工具**：`list_trading_accounts`（手操账号列表）、`get_manual_trade_journal`（手操平仓与纪律标签）、`get_m5_price_action_context`（M5 裸 K 与 EMA20）、`get_coaching_rules_and_lessons`（盘前纪律）以及 **`publish_ai_review`**（将 AI 助手的三段式复盘与逐笔点评直接回写至 MT5 / MT4 面板）。
- 无需额外申请/计费第三方 API Key，无需折腾 MT5 `WebRequest` 域名放行。

## 二、标准复盘模板（导出 / 导入）
直连模型 API 与 MQL5 Market 独立版内置 **1 套标准显示格式模板**（`price_action_core.md` 价格行为实战复盘）：
1. 在 **工作台设置 → AI 复盘** 点击 **导出模板 (.md)**。
2. 保留 `## 1~4` 四个标准章节标题（确保面板正常显示），各章节下的分析规则可按你的交易体系自由改写。
3. 点击 **导入模板 (.md)** 立即生效，或随时点击 **恢复默认**。
