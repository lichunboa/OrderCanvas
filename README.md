<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/brand/logo-dark-transparent-6x.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/brand/logo-light-transparent-6x.png">
  <img src="assets/brand/logo-light-transparent-6x.png" alt="OrderCanvas — Native Visual Order Execution, R:R Position Sizing & Bar Replay for MT5 & MT4" width="320">
</picture>

# OrderCanvas — Native Visual Order Execution, R:R Position Sizing & Bar Replay for MT5 & MT4

**Visual On-Chart Order Execution, Long/Short R:R Position Sizing, OHLC Candle Magnet & Single-Chart Bar Replay — Natively Inside MetaTrader 5 (MT5) & MetaTrader 4 (MT4) on Windows & macOS**  
*Zero DLL · Zero Webhook Latency · True Net Break-Even · Built-In AI Trade Review & Keyless Claude / Cursor / Codex MCP*

[![Release](https://img.shields.io/github/v/release/lichunboa/OrderCanvas?label=release&color=2563eb)](https://github.com/lichunboa/OrderCanvas/releases/latest)
![Platform](https://img.shields.io/badge/MetaTrader-5%20%26%204-1f6feb)
![Engine](https://img.shields.io/badge/Visual%20Execution-Native%20MQL-10b981)
![OS](https://img.shields.io/badge/Windows%20%7C%20macOS%20Retina-supported-475569)
![No DLL](https://img.shields.io/badge/DLL%20%2F%20Webhook-none-2ea44f)
![MCP](https://img.shields.io/badge/AI%20Review-Claude%20%7C%20Cursor%20%7C%20Codex%20MCP-7c3aed)
[![Workbench](https://img.shields.io/badge/Price%20Action%20Suite-MPL--2.0-f97316)](TVStudySuite)

**English** · [简体中文](README.zh-CN.md)

[Official Website](https://getordercanvas.com/oc/shop?lang=en) · [Download `v3.0.1`](https://github.com/lichunboa/OrderCanvas/releases/latest) · [YouTube Full Guide](https://youtu.be/rU0l1XlXNdo) · [MQL5 Market (MT5)](https://www.mql5.com/en/market/product/201771) · [MQL5 Market (MT4)](https://www.mql5.com/en/market/product/207681) · [**User Guide**](docs/USER_GUIDE.md) · [AI Review & MCP](docs/AI_REVIEW_SKILLS.md) · [Install Guide](docs/INSTALL.md) · [All Features](docs/FEATURES.md) · [Changelog](CHANGELOG.md) · [Telegram](https://t.me/OrderCanvasbot)

</div>

![OrderCanvas v3.0.1 — Visual Green/Red R:R Drag-Line Auto Lot Sizing, Compact Top-Right Ticket & 120ms Real-Time Bottom Trading Dock Inside MT5 & MT4](images/3.0.1/01-hero-v301-rr-ticket-dock.png)

> **Stop juggling TradingView in one window and a clunky MetaTrader F9 dialog (or lagging webhook bridge) in another.**  
> **OrderCanvas `v3.0.1`** brings the visual **Long / Short R:R Position Tool**, **Drag-to-Size Risk Calculator (`Risk %` / `Fixed Cash`)**, **Half-Candle `⊕` OHLC Magnet**, **Staged Partial-Exit Capsules**, **Commission + Swap Net Break-Even**, **Single-Chart Intraday Bar Replay**, and **AI Price Action Trade Review** directly onto your live **MT5 & MT4** broker chart — compiled in **100% pure native MQL** with **zero DLLs** and **zero bridge delay**.

## Why Traders Switch to OrderCanvas

| Workflow / Capability | Raw MT5 / MT4 | TradingView + Webhook Bridge | **OrderCanvas `v3.0.1` (Native MT5 & MT4)** |
|---|---|---|---|
| **Visual Long / Short R:R Position Tool & Auto Lot Sizing** | Manual F9 popup + external lot calculator | Visual R:R box, **does not auto-calculate broker MT5/MT4 lots** | **Green/Red R:R zones on chart (`0px` lag)**; dragging SL recalculates exact broker lots live (`Risk %`, `Fixed Cash`, `% Equity`, `Margin`, `Lots`) |
| **Execution Path & Bridge Reliability** | Native socket, slow manual entry | `300–1,500 ms` webhook hop, dropped alerts, Pine repainting & CFD feed spread mismatch | **Direct native MT5/MT4 execution (`0 ms` bridge latency, `0` dropped webhooks)** using your broker's real Bid/Ask & Tick Size |
| **Bridge & Replay Subscription Overhead** | `0 USD` | Separate charting tier + webhook bridge subscription | **Zero bridge fees** · Free in Strategy Tester · 30-Day Free Trial · One-time Lifetime option (`46.9 USD`) |
| **Half-Candle `⊕` OHLC Magnet** | None | Basic weak magnet | **Inline `⊕` on every SL/TP capsule**: left half snaps **High/Low**, right half snaps **Open/Close** (`Shift` for free price) |
| **Partial Take-Profit & Per-Trade Trailing** | Manual right-click close | Complex alert scripts | **Drag out `25% / 40% / 50% / 75%` staged capsules** with right-axis tags + per-trade **`🛡` Shield** (`ATR`, `EMA20`, `Fixed-R`, `Step-R`) |
| **True Post-Cost Net Break-Even** | Mental math (ignores fees & swap) | Unaware of real broker swap/commission | **Consolidated purple Net Break-Even line** factoring round-turn commission + accumulated swap; **1-click green Lock** |
| **Intraday Historical Bar Replay** | Strategy Tester resets workspace | Intraday M1/M5 Bar Replay locked behind paid tiers | **Single-chart in-place Bar Replay**: `✂` Scissors cut, **9 speeds** (`1 tick` to `5m`), isolated virtual account |
| **Multi-Chart Drawing Sync (`1,500+` Objects)** | No native cross-chart sync | Paid multi-chart layout tiers | **`O(log N)` Zero-IPC prefix range-jump (`< 1 ms`)** across 8 tiled MT5 layouts — zero freeze even alongside heavy `autotrade` EAs |
| **Real-Time Bottom Trading Dock** | Clunky Toolbox, no R or MAE | Separate broker panel | **120ms compact tabular dock** (`0px` cent jitter, `< 0.5 ms/tick`), Planned `R`, millisecond-tick **MAE needles**, 1-click K-line locate |
| **AI Trade Review, MCP & `2x` Share Poster** | Manual Excel / screenshot paste | Third-party trade journal subscription | **Built-in AI Review** (auto Manual-vs-EA isolation, **Expectancy `E` 4-card KPI**, 7-col symbol table), **keyless Claude / Cursor / Codex MCP**, & **`2x` HD Obsidian `Hide $` Poster** |
| **Prop-Firm Safety, DLLs & macOS Retina** | Safe, poor Retina UI scaling | External bridge IPs flagged by some prop firms | **100% pure MQL5/MQL4 (`0` DLLs)**, `0.97s` zero-residue unload, DPI-native on **Windows & macOS Wine/CrossOver 4K/5K Retina** |

## See OrderCanvas `v3.0.1` in Action

### 1. Visual Long/Short R:R Drag-Line Risk Sizing & Compact Top-Right Ticket
Click **Buy** or **Sell** to project dashed **Entry, Stop Loss, and Take Profit** draft lines on the chart — **nothing is sent to your broker until you confirm** (unless you explicitly toggle *1-Click Trading*). Drag your Stop Loss across candles while green/red R:R shading tracks at **`0px` lag** and lot size updates live for your exact `Risk %` or `Fixed Cash` budget across **Market, Limit, Stop, and Stop-Limit** modes.

![Visual R:R Drag-Line Risk Sizing & Unified 4-Mode Order Ticket](images/3.0.1/mql5-en/01-risk-sizing-drag-stop.gif)

### 2. Half-Candle `⊕` OHLC Magnet, Staged Exit Capsules & True Net Break-Even
Every SL/TP capsule carries an inline **`⊕`** magnet button right beside `×`: touch the **left half** of any candle to snap **High / Low**, or the **right half** to snap **Open / Close** (hold `Shift` to place freely). Stack multiple entries and OrderCanvas automatically plots their **consolidated purple Net Break-Even line** (including round-turn commission and swap); lock `+0.00` net break-even in one click or drag out up to 3 **staged partial-exit capsules (`25% / 40% / 50% / 75%`)** with live right-axis price tags.

<p align="center">
  <img src="images/3.0.1/02-candle-magnet-staged-be.png" alt="Half-Candle OHLC Magnet, Staged Exits & Net Break-Even" width="49%">
  <img src="images/3.0.1/mql5-en/02-break-even-staged-exits.gif" alt="Net Break-Even & Staged Exits Animated Loop" width="49%">
</p>

### 3. `120ms` Real-Time Compact Bottom Trading Dock (`0px` Jitter · `< 0.5ms/tick`)
Redesigned in `v3.0.1` with **compact digit-fitted monotonic tabular slots** — eliminating legacy 7-character header whitespace gaps (`Floating` to `0.00` stays `<= 16px` tight) while guaranteeing **`0px` column jitter** and **zero full-bitmap re-uploads** during rapid 4K/5K quote ticks. Manage panel, manual/mobile (`Magic 0`), and external EA orders in one place without ever allowing auto-protection rules to touch external EA trades.

![OrderCanvas v3.0.1 Compact Real-Time Bottom Trading Dock](images/3.0.1/03-compact-realtime-dock-v301.png)

### 4. Single-Chart Historical Bar Replay (`✂` Scissors Cut · 9 Speeds · Virtual Account)
Practice price action on `XAUUSD`, `NAS100`, `US500`, `EURUSD`, or `BTCUSD` right inside your active chart. Slice back to any historical bar with the **`✂` Scissors** tool, step or stream across **9 playback speeds** (`1 tick`, `1s`, `1m`, `5m`), and execute virtual orders, staged partial closes, and net break-even locks on an **isolated simulated account** — your real balance is never touched.

<p align="center">
  <img src="images/3.0.1/04-in-chart-bar-replay.png" alt="Single-Chart Historical Bar Replay" width="49%">
  <img src="images/3.0.1/mql5-en/03-in-chart-replay-virtual-trade.gif" alt="In-Chart Bar Replay Virtual Execution GIF" width="49%">
</p>

### 5. Built-In AI Price Action Review, Keyless MCP & `2x` HD Obsidian Share Poster
The **AI Review** dock tab automatically isolates external EA deals so only your **manual discretionary trades** are evaluated. Upgraded in `v3.0.1` with a **4th Bento KPI card (`Expectancy E` mathematical equation)** and a **7-column per-symbol breakdown table**, it delivers a 3-part tactical diagnosis (*What Worked Well / Core Losing Actions / Next-Session Discipline*), jumps straight to any trade's exact K-line on click, connects **keyless via LAN/stdio MCP** to **Claude, Cursor, or Codex** (`publish_ai_review` writes straight back to the panel), and exports a **`2x` HD Obsidian Share Poster** with full-text **`Hide $`** privacy redaction (`%` and `R` multiples only) or UTF-8 `.md`.

<p align="center">
  <img src="images/3.0.1/analysis.png" alt="OrderCanvas v3.0.1 Return & Actual Risk (MAE) Curve, Expectancy E & Session Performance" width="49%">
  <img src="images/3.0.1/05-ai-review-poster-v301.png" alt="OrderCanvas v3.0.1 Built-In AI Price Action Review & Per-Trade K-Line Locate" width="49%">
</p>

<p align="center">
  <img src="images/3.0.1/mql5-en/04-history-locate-analytics-mae.gif" alt="Trade History, Actual Risk MAE Curve & Hide-$ Privacy Mode Animated Loop" width="49%">
  <img src="images/3.0.1/mql5-en/06-ai-review-locate-share-poster.gif" alt="AI Price Action Review & Performance Analytics Animated Loop" width="49%">
</p>

### 6. Open-Source `MPL-2.0` Price Action Workbench & `O(log N)` Zero-IPC Multi-Chart Sync
Apply the built-in **TVStudySuite** (`MPL-2.0`) Price Action template in one click: **EMA 20**, higher-TF EMA, prior-day High/Low/Close, measuring & exhaustion gaps, `ii / ioi` inside/outside bars, **`09:30 ET` RTH Bar Count (`B1–B81`)**, **`H1 / H2 / L1 / L2`** second-entry signals, and **`US 23/5`** session & native economic calendar markers. Tile up to **8 multi-timeframe charts** with **`O(log N)` lexicographical prefix range-jump drawing sync (`< 1 ms` across `1,500+` `autotrade` & study objects)** and `0-RPC` idle frame caching.

<p align="center">
  <img src="images/3.0.1/06-pa-workbench-multichart.png" alt="MPL-2.0 Price Action Workbench & O(log N) Multi-Chart Sync" width="49%">
  <img src="images/3.0.1/mql5-en/05-pa-studies-templates-workbench.gif" alt="Price Action Workbench, 9-Group Live Preview Settings & Hotkeys GIF" width="49%">
</p>

### 7. Unified macOS & Windows Desktop Hub `v4.8.1` (Plugin-Only OTA & QR LAN MCP)
Install, update, or cleanly uninstall OrderCanvas across every MT5 & MT4 terminal on Windows (`OrderCanvas-Installer.exe`) and macOS Wine/CrossOver (`OrderCanvas Hub.app`) in one click — featuring **Plugin-Only OTA** hot-updates, pure UTC membership seat sync, and 1-scan QR MCP setup for Claude, Cursor, and Codex.

![OrderCanvas v3.0.1 9-Group Live-Preview Bento Settings & Price Action Studies Inside MT5](images/3.0.1/07-desktop-hub-v481.png)

### 8. Full-Feature Animated Gallery (`v3.0.1` Multi-Chart Drawing Sync, Pending Drag, Bento Guardrails, 22-Metric Account Dock & Measured Move)

| Multi-Chart Same-Symbol Drawing Sync (`M5 <-> H1`) | Pending Order Drag-Line, Expiry & Compact P&L Bar |
|---|---|
| ![Zero-IPC Multi-Chart Drawing Sync](images/3.0.1/mql5-en/07-multichart-drawing-sync.gif) | ![Pending Order Drag-Line & Compact Floating Bar](images/3.0.1/mql5-en/08-pending-order-drag-and-compact-bar.gif) |
| **34 native drawing types** sync bidirectionally in `< 1 ms` (`O(log N)` Zero-IPC range-jump): draw, drag, recolor, and delete across tiled `M5` & `H1` charts with zero lag. | Switch **Market / Limit / Stop** drafts, drag Entry & SL lines with `0px` live `Risk %` sizing, arm on-line **`🕒` expiry**, and collapse into the live Floating P&L strip. |

| 9-Group Bento Settings, Daily Loss Guard & 12 UI Languages | 1-Click 50% Partial Close, Reverse & 22-Metric Account Dock |
|---|---|
| ![9-Group Bento Settings & Risk Guardrails](images/3.0.1/mql5-en/09-bento-settings-riskguard-i18n.gif) | ![1-Click Partial Close, Reverse & 22-Metric Account Dock](images/3.0.1/mql5-en/10-account-dock-partial-close-reverse.gif) |
| Live-preview **9 Bento groups**, post-commission/swap **Net Break-Even buffer**, **Max Daily Loss % Guardrail**, hotkeys, and **12 UI languages** switched in place. | Execute **1-click 50% partial close** and synchronous **`⇅` position reverse** from on-chart capsules, backed by **22 live Account metrics** and a **30-day realised P&L histogram**. |

| Half-Candle `⊕` OHLC Magnet, Measured Move & Study Presets | Desktop Hub `v4.8.1` (Plugin-Only OTA, Seat SSOT & QR LAN MCP) |
|---|---|
| ![Half-Candle OHLC Magnet, Measured Move & Templates](images/3.0.1/mql5-en/11-candle-magnet-measured-move-templates.gif) | ![OrderCanvas Desktop Hub v4.8.1 Control Center](images/3.0.1/hub-v481-desktop-control-center.gif) |
| Snap SL/TP to exact wick High/Low or body Open/Close via **`⊕`**, anchor **AB=CD Measured Move & Trading Range** geometry, and switch **6 built-in + 8 custom templates**. | Unified **macOS & Windows Desktop Hub `v4.8.1`**: 1-click MT5/MT4 terminal injection, **Plugin-Only OTA** hot-update, pure UTC seat sync, and keyless **Claude / Cursor / Codex MCP**. |


## What's New in `v3.0.1` + Desktop Hub `v4.8.1` (2027-01-01)

- **Zero-IPC `O(log N)` Multi-Chart Drawing Sync & Idle Zero-RPC Engine**: `O(log N)` lexicographical prefix range-jump skips `#`, `autotrade `, `OC_`, `TVST_`, and `TVTM_` ranges in **`< 1 ms`** (`<= 47` reads across `1,500+` objects), paired with `O(1)` zero-RPC `SyncMainView()` caching and staggered `15–35s` idle checks (`0ms` event reactivity).
- **Compact `120ms` Real-Time Tabular Dock (`0px` Jitter)**: digit-fitted monotonic header and column slots eliminate the 7-character header whitespace gap (`Floating -> 0.00 <= 16px`), hold `0px` cent jitter at `< 0.5 ms/tick` without dock bitmap re-uploads, and add an `O(1)` deal-count dirty gate on history refreshes.
- **Compact Top-Right Ticket, Unified 4-Mode Lifecycle & `0px` Panel Drag**: clean draft graduation on fill, `Esc` dismiss, pending takeover hotkey isolation, `0px` lockstep panel drag, global `TOAST_CANVAS` foreground binding across 12 UI languages, default single-pane attach (`ShowATR14 = false`), and shared subchart calendar feeds.
- **AI Review Expectancy `E` 4th Card, 7-Column Symbol Table & Pure UTC Days-Left**: expanded Expectancy `E` equation card, 7-column symbol breakdown, unified `0px` filter bar, direct `Settings -> AI Review` run closure, and pure UTC calendar-day license expiry parity (`TimeGMT() / 86400`).
- **Desktop Hub `v4.8.1` (`macOS` & `Windows`)**: decoupled **Plugin-Only OTA** hot-updates, unified three-site DB entitlement SSOT, Windows mutex self-healing, `O(1)` terminal topology watch, and automatic NTFS `.old.*` cleanup. Full details in [CHANGELOG.md](CHANGELOG.md).

<details>
<summary><strong>Previous Release Highlights (v3.0.0, v2.2.5 – v1.13.0) — Click to expand</strong></summary>

- **`v3.0.0` (2026-12-23)**: Introduced the built-in **AI Review** workbench (automatic manual-vs-EA attribution isolation & 1-click K-line locate), `2x` HD Obsidian **Share** poster with full-text `Hide $` privacy redaction & `.md` export, unified macOS & Windows Desktop Hub `v4.8.0` with bidirectional LAN/stdio MCP (`publish_ai_review`), `93x` faster `D1/W1/MN1` `TVStudySuite` hot path (`10.1ms -> 69.9μs`), 9-group `ⓘ` Bento Settings, 8-step interactive guide, 12 UI languages, and `0.97s` zero-residual clean unload.
- **`v2.2.5` (2026-12-19)**: Staged partial-exit capsules (`25% / 40% / 50% / 75%`) with live right-axis tags, directional half-candle `⊕` OHLC magnet, millisecond-tick scale-in **MAE** & Equity risk needles, `Hide $` privacy mode, and in-chart `2x` HD Trade Report Card.
- **`v2.2.4` (2026-12-14)**: Eliminated `100,000`-bar ring-buffer `CHART_BEGIN` viewport jumps via deterministic `CHART_END` anchoring + `TVSafeNavigateKeepNearBar` readback self-healing, added Order-line `Minimal mode`, and accelerated 4K Retina multi-order rendering.
- **`v2.1.9` (2026-12-07)**: Added inline `⊕` OHLC candle magnet directly on SL/TP capsules, `US 23/5` extended trading schedule with `09:30 ET` RTH `B1–B81` bar-count lock, `< 600ms` macOS Retina cold start, and dedicated `OrderCanvas-MT4.tpl`.
- **`v2.1.8` (2026-12-02)**: Focused single-purpose Obsidian popovers, per-position `🛡` Protection Shield (`Global Rules | This Trade`), 1:1 Compact ticket symmetry, `< 400ms` timeframe/layout switching, and `< 10ms` `B / S` hotkey line projection.
- **`v1.16.0 – v1.18.1`**: Unified MT5 (`.ex5`) & MT4 (`.ex4`) dual-platform delivery in a single installer sharing 2 license seats, closed-bar EMA / Step-R trailing, Planned `R` discipline badges, and Order-line `🕒` Time-in-Force.
- **`v1.13.0 – v1.15.3`**: Single-chart Historical Bar Replay with simulated broker ledger, 2-column Bento Settings with instant live chart preview, 3-state gray reference TP/SL lines, and consolidated multi-position Net Break-Even cost line.
- See the complete version history in [**CHANGELOG.md**](CHANGELOG.md).

</details>

## Quick Start (3 Steps · Under 60 Seconds)

1. **Download Desktop Hub `v4.8.1`** from [GitHub Releases](https://github.com/lichunboa/OrderCanvas/releases/latest) or the [Official Website](https://getordercanvas.com/oc/shop?lang=en): run **`OrderCanvas-Installer.exe`** on Windows or open **`OrderCanvas Hub.app`** on macOS for automatic MT5 & MT4 detection and 1-click installation (or unzip `OrderCanvas-3.0.1.zip` and run `Install.bat` / `bash Install-Mac.command`).
2. Refresh **Navigator** in MetaTrader 5 or MetaTrader 4, drag **OrderCanvas** onto any chart, and enable **Algo Trading / AutoTrading** — your existing chart colors stay untouched, and the toolbar *Templates* menu lets you apply Price Action studies anytime.
3. **Try free immediately**: run every feature in the **Strategy Tester without a key**, or add `https://getordercanvas.com` under *Tools → Options → Expert Advisors → Allow WebRequest* to activate your **30-Day First-Month Free Trial** (2 shared MT5/MT4 seats) in one click.

## Open-Source Components + Commercial Product

| Repository Path | License | What It Provides |
|---|---|---|
| [`OpenUtilities/`](OpenUtilities/) | **MIT** | Standalone MQL5 utility headers: risk-based lot sizing, candle countdowns, expiry calendar math, capsule collision layout, and DPI/wheel geometry |
| [`TVStudySuite/`](TVStudySuite/) | **MPL-2.0** | Full source code of the **Price Action Workbench** indicator (`EMA20`, higher-TF EMA, gaps, `ii/ioi`, prior-day H/L/C, RTH `B1–B81` bar count, `H1/H2/L1/L2` signals) — also shipped inside every release zip |
| **OrderCanvas Panel (`OrderCanvas.ex5` / `.ex4`)** | **Commercial** | Visual order ticket, draggable R:R execution engine, staged exits, Bar Replay virtual broker, AI Review UI, and Desktop Hub ([open-source boundary policy](docs/OPEN_SOURCE.md)) |

Need documentation or want to contribute?
- **Traders**: [User Guide](docs/USER_GUIDE.md) · [All Features](docs/FEATURES.md) · [Install & macOS Setup](docs/INSTALL.md) · [AI Review & MCP Guide](docs/AI_REVIEW_SKILLS.md)
- **Developers & Contributors**: [Developer Guide](docs/DEVELOPERS.md) · [Project Structure](docs/PROJECT_STRUCTURE.md) · [Contributing](CONTRIBUTING.md) · [Issues](https://github.com/lichunboa/OrderCanvas/issues) · [Security](SECURITY.md)

## Plans & Licensing (MT5 & MT4 Shared Seats)

| Plan | Price (USD) | Included Seats & Access |
|---|---|---|
| **Strategy Tester Evaluation** | **0 USD** | Unlimited visual backtesting in MT5 / MT4 Strategy Tester without a key |
| **First-Month Free Trial** | **0 USD · 30 Days** | Full live & demo chart features via 1-click online activation (2 shared MT5 & MT4 seats) |
| **Monthly** | **2.9 USD / mo** | 2 shared MT5 & MT4 trading account seats, self-service rebinding |
| **Quarterly / Semi-Annual** | **7.9 USD / 14.9 USD** | 2 shared MT5 & MT4 trading account seats + all updates |
| **Yearly** | **29 USD / yr** | 2 shared MT5 & MT4 trading account seats + all updates |
| **Lifetime** | **46.9 USD (one-time)** | 2 shared MT5 & MT4 seats permanently, including future `v3.x+` updates |

Manage seats and instant self-service account rebinding at [getordercanvas.com](https://getordercanvas.com/oc/shop?lang=en) or Telegram [@OrderCanvasbot](https://t.me/OrderCanvasbot) (Card, Apple Pay, Google Pay, PayPal, WeChat Pay, and low-fee `BSC / Arbitrum / Polygon / TRC20` USDT; 14-day refund guarantee). A standalone network-free edition is also available on the [MQL5 Market (MT5)](https://www.mql5.com/en/market/product/201771) and [MQL5 Market (MT4)](https://www.mql5.com/en/market/product/207681).

## FAQ

**Is OrderCanvas safe for Prop Firm challenges (FTMO, FundedNext, The5ers, etc.)?**  
Yes. OrderCanvas is a **100% pure MQL5 / MQL4 manual execution assistant** with **zero DLLs** and **zero third-party cloud bridge IPs**. Every order is placed directly from your own MetaTrader terminal, and automated break-even / trailing stops never touch external EA magic numbers.

**Does it work natively on macOS (Apple Silicon M1/M2/M3/M4)?**  
Yes. MetaTrader 5 and MetaTrader 4 on macOS (official MetaQuotes Wine package and CrossOver, including 4K/5K Retina displays) are first-class targets supported by `OrderCanvas Hub.app v4.8.1`, PingFang Retina typography, and zero-idle-redraw rendering.

**Hedging or Netting accounts? Forex, Gold (`XAUUSD`), Indices, or Crypto?**  
All of them. OrderCanvas reads contract specifications, tick size, tick value, commission, and margin requirements directly from your broker symbol — supporting hedging, netting (partial closes via opposite deal), and exchange accounts across FX, metals, indices, stocks, and crypto.

**Does it place automated signals on its own?**  
No. OrderCanvas is a visual execution, risk-management, replay, and review workbench for discretionary traders. Nothing is sent until you confirm (or click in 1-Click / Hotkey mode), and optional protection rules (`Auto BE`, `Trail`, `Staged TP`) only manage trades when you turn them on.

## Risk Notice

Trading foreign exchange, precious metals, indices, and CFDs on margin carries a high level of risk and may not be suitable for all investors. OrderCanvas is a chart execution and analysis tool; it provides no trading signals and no investment advice. Always verify settings on a Demo account first.

OrderCanvas is an independent software product and is not affiliated with, sponsored by, or endorsed by MetaQuotes Ltd. or TradingView, Inc. "TradingView" and "MetaTrader" are trademarks of their respective owners, referenced strictly to describe UX workflow compatibility and platform support.

© 2026–2027 OrderCanvas. All rights reserved. See [LICENSE](LICENSE). The `TVStudySuite` Price Action workbench is licensed separately under MPL-2.0 ([`TVStudySuite/`](TVStudySuite)) and `OpenUtilities` under MIT ([`OpenUtilities/`](OpenUtilities)).
