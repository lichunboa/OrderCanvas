# OrderCanvas AI Review — MCP Assistant & Standard Skill Template

## 1. Connect AI Assistant via MCP (Recommended)
OrderCanvas Desktop Hub (`v4.7.2+`) exposes a local LAN & stdio MCP server directly inside **Workbench Settings → AI Review**:
- **Tools**: `list_trading_accounts`, `get_manual_trade_journal`, `get_m5_price_action_context`, `get_coaching_rules_and_lessons`, and **`publish_ai_review`** (writes your AI assistant's 3-part diagnosis & per-trade verdicts straight back into MT5/MT4).
- Zero API key billing or `WebRequest` allowlist setup required.

## 2. Standard Skill Template (Export / Import)
If you also use the direct LLM API channel (or standalone MQL5 Market edition), OrderCanvas includes **1 canonical display-compatible template** (`price_action_core.md`):
1. Click **Export (.md)** in **Workbench Settings → AI Review**.
2. Keep the four section headings (`## 1..4`) so the panel renders reliably; freely edit the strategy rules beneath each section.
3. Click **Import (.md)** to activate, or **Restore Default** at any time.
