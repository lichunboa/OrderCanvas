<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/brand/logo-dark-transparent-6x.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/brand/logo-light-transparent-6x.png">
  <img src="assets/brand/logo-light-transparent-6x.png" alt="OrderCanvas for MT5 & MT4" width="320">
</picture>

# OrderCanvas — MT5 & MT4 Visual Trading Panel

**A visual trading panel and manual trade manager for MetaTrader 5 (MT5) and MetaTrader 4 (MT4).**

Plan chart-based orders using draggable Entry, Stop Loss (SL) and Take Profit (TP) draft lines; calculate risk-based lot size from the stop distance; manage break-even and partial closes on position lines; and review trading performance, equity and drawdown in the same chart workspace. Optional one-click execution is separate from the normal order-preview workflow. OrderCanvas also includes an open-source price-action workbench.

[![Release](https://img.shields.io/github/v/release/lichunboa/OrderCanvas?label=release)](https://github.com/lichunboa/OrderCanvas/releases/latest)
![Platform](https://img.shields.io/badge/MetaTrader-5%20%26%204-1f6feb)
![OS](https://img.shields.io/badge/Windows%20%7C%20macOS-supported-555)
![No DLL](https://img.shields.io/badge/DLL-none-2ea44f)
[![Workbench](https://img.shields.io/badge/workbench-MPL--2.0-orange)](TVStudySuite)

**English** · [中文](README.zh-CN.md)

[Official website](https://getordercanvas.com/oc/shop?lang=en) · [YouTube Full Guide](https://youtu.be/rU0l1XlXNdo) · [MQL5 Market](https://www.mql5.com/en/market/product/201771) · [Download](https://github.com/lichunboa/OrderCanvas/releases/latest) · [**User guide**](docs/USER_GUIDE.md) · [AI Review & MCP](docs/AI_REVIEW_SKILLS.md) · [Install guide](docs/INSTALL.md) · [All features](docs/FEATURES.md) · [Changelog](CHANGELOG.md) · [Telegram](https://t.me/OrderCanvasbot)

</div>

![OrderCanvas 3.0.0: Drag-Line 0px Risk Sizing, Net Break-Even, Historical Bar Replay, Built-In AI Review Workbench, 2x HD Share Poster & Unified Mac/Win Hub](images/2.2.5/mql5-en/01-risk-sizing-drag-stop.gif)

## Version 3.0.0 (Built-In AI Review & 2x HD Share Poster, Unified Mac + Win Hub `v4.8.0` LAN MCP, `93x` Faster Higher-TF Drag, Minimalist 9-Group `ⓘ` Settings, 8-Step Guide, 12 Languages & `0.97s` Clean Unload)

- **Built-in AI Review workbench & 2x HD Share Poster**: automatically isolates external EA orders to attribute manual trades only (`TVTradeJournalSpool`), generates a structured 3-part diagnosis (*What worked / Costly actions / Next-day discipline*), jumps straight to the exact K-line when clicking any trade row, exports UTF-8 Markdown (`.md`), and renders a 2x HD Obsidian **Share** poster with full **Hide $** privacy masking across both KPI metrics and review prose.
- **Unified macOS & Windows Desktop Hub (`v4.8.0`) with bidirectional LAN MCP + custom models**: scan QR or copy config to connect **Claude, Cursor, or Codex** keyless over local LAN/stdio MCP—including `publish_ai_review` to write reviews straight back into the MT5/MT4 panel—or configure DeepSeek / OpenAI / Gemini / compatible endpoints with single-click canonical price-action `.md` template export/import (licensed edition also supports optional daily scheduled price-action analysis sync).
- **Minimalist 9-group Workbench Settings (`ⓘ` hover guides) + 8-step first-run guide + 12 UI languages**: reorganized Settings into 9 focused groups with hover `ⓘ` bubble examples, expanded the interactive onboarding guide to 8 steps, and supported **12 UI languages across core panel, toolbar, and settings controls (with full English & Chinese tactical prose)** (`ZH-CN`, `ZH-TW`, `EN`, `JA`, `KO`, `ES`, `PT`, `RU`, `DE`, `FR`, `TR`, `VI`).
- **Higher-TF (`D1/W1/MN1`) `93x` drag speedup & core engine polish**: `93x` faster `TVStudySuite` hot path (`10.1ms -> 69.9μs`), zero idle `FlushRender` redraws on macOS Wine, `MN1` new-bar boundary anti-snap-back, `0.97s` zero-residual clean EA unload, `0px` real-time green/red R:R zone tracking while dragging SL/TP or scaling the Y-axis, default leftmost `50%` chart shift on load freeing right-side Y-axis pan space, overnight sleep/reconnect anti-jump guard, and smooth macOS Wine 4K Retina rendering. Full details in the [changelog](CHANGELOG.md).

## Version 2.2.5 (Staged Exit Capsules & Half-Candle `⊕` Magnet, Millisecond Tick MAE & Equity Risk Needles, Native 2x PNG Share Poster & Hub v4.6.1)

- **Staged percentage TP / SL capsules & directional half-candle `⊕` OHLC magnet**: staged partial exits render as full `PaintChipSkin` capsules with live right-axis markers, 1-click left-half High/Low vs. right-half Open/Close candle snapping (`Shift` bypass), and `25% / 40% / 50% / 75%` + target-cash price solving.
- **Millisecond-tick & scale-in volume MAE + flat History / Analysis controls**: true in-trade adverse excursion integrated across millisecond ticks and in-flight volume segments, toggleable Equity MAE risk needles, single-layer calendar & symbol filters, and 1-click **Hide $** (`%` and `R` multiples).
- **Instant in-chart 2x HD PNG Share Poster & Desktop Hub `v4.6.1`**: pure-MQL lossless PNG + QR report poster copied straight to your clipboard, smooth top `▼` chart-shift rail (`10%..50%`), and Desktop Hub `v4.6.1` with per-item Uninstall and 1-QR LAN MCP. Full details in the [changelog](CHANGELOG.md).

### See it work (v2.2.5)

**Drag-line fixed-risk lot sizing & 4 order types** — drag Stop Loss to auto-size lots across Market, Limit, Stop, and Stop Limit drafts:

![Drag-Line Auto Risk Sizing & 4 Order Types](images/2.2.5/mql5-en/01-risk-sizing-drag-stop.gif)

**True net break-even (commission + swap) & multi-order protection** — consolidated purple net break-even line and 1-click BE lock across stacked entries:

![True Net Break-Even & Multi-Order Protection](images/2.2.5/mql5-en/02-break-even-staged-exits.gif)

**Single-chart historical bar replay & virtual execution** — jump to any historical date in place, step bars across 9 speeds, and trade with virtual risk sizing:

![Single-Chart Historical Bar Replay & Virtual Execution](images/2.2.5/mql5-en/04-in-chart-replay-mae.gif)

**Click-to-locate trade history, MAE risk needles, Hide-$ privacy & 2x HD report card** — click any closed History row to jump directly to its exact K-line on chart, expand Analysis for amber MAE risk needles & Hidden $ privacy mode, and share a 2x HD report card:

![Click-to-Locate Trade History, MAE Risk Needles, Hide-$ Privacy & 2x HD Report Card](images/2.2.5/mql5-en/05-history-locate-analytics-mae.gif)

**1-click Price Action studies, synced 2nd-chart layouts & fast hotkeys** — toggle Clean Candles / EMA20 / H1-L2 / ATR14 in 1 click, launch synchronized multi-timeframe charts, and execute with hotkeys:

![1-Click Chart Templates, Price Action Studies, Multi-Chart Layouts & Hotkeys](images/2.2.5/mql5-en/07-pa-studies-dual-chart.gif)

## Version 2.2.4 (100k-Bar Ring-Buffer Viewport Anti-Jump Guard, Order-Line Minimal Mode & Multi-Order 4K Retina Fluency)

- **100,000-bar ring-buffer viewport anti-jump fix & readback self-healing guard**: `FollowNewBars` now anchors exclusively to `CHART_END` instead of relative `CHART_CURRENT_POS` shifts, paired with `TVSafeNavigateKeepNearBar` post-navigation readback self-healing across zoom, pan release, native drawing yield, and wheel pan on both MT5 and MT4 so full 100k-bar charts never jump back to `CHART_BEGIN`.
- **Order-line `Minimal mode` & per-icon hover micro-interactions**: uncollapsed order-line capsules stay clean by default (no `M·` prefix on manual `Magic=0` trades) with an optional `Settings -> Order lines -> Minimal mode` toggle, dedicated icon/text cell widths, and crisp per-action hover highlights + 1-line tooltips.
- **Multi-order & Mac Wine 4K Retina fluency**: adaptive `CCanvas` / GDI rasterization coalescing for smooth multi-order updates on 4K Retina & low-spec systems, plus strict SemVer anti-downgrade guards in Desktop Hub. Full details in the [changelog](CHANGELOG.md).

## Version 2.1.9 (On-Line `⊕` SL/TP Capsule Candle Magnet, US `23/5` & RTH `B1–B81` Lock, Ultra-Low-Latency Retina Engine)

- **Direct on-line `⊕` OHLC candle magnet on SL / TP capsules & unified `Candle magnet` toggle**: draft, pending, and live SL/TP capsules now include an anti-aliased `⊕` crosshair button right beside `×` (`[ 0.02 | -25.00 USD | ⊕ | × ]`) so you can snap to candle High/Low (left half) or Open/Close (right half) in 1 click without opening a modal (`Shift` for free placement); passive drag-snap and explicit `⊕` snapping are cleanly unified under `Settings -> Order lines -> Candle magnet`.
- **US `23/5` all-session trading schedule & `09:30 ET` RTH `B1–B81` lock**: upgraded sessions and Price Action bar counting for US `23/5` extended-hours trading (`21:00 ET` Sunday open, Mon–Thu `20:00–21:00 ET` clearing break) with RTH Bar Count (`B1–B78` cash / `B1–B81` futures) anchored strictly to the `09:30 ET` opening bell and selectable `Auto / FX 08-17 / US RTH / US 23/5` modes.
- **Ultra-low-latency macOS Retina engine (`< 600ms` init), deterministic Z-order & MT4 template**: eliminated macOS Wine Retina `OnTimer` freezes, unified visual Z-order layers across ticket, Settings, `LOTS` input labels, and order lines, added busy-state toast guards, and included a dedicated `OrderCanvas-MT4.tpl` template alongside `OrderCanvas.tpl`. Full details in the [changelog](CHANGELOG.md).

<details><summary>2.1.9 new screenshots · On-line ⊕ SL/TP capsule snap, Candle magnet Settings & US 23/5 RTH B1–B81</summary>

![On-line ⊕ crosshair on SL/TP capsules: candle left half snaps High/Low, right half Open/Close](images/2.1.9/capsule-pick-left.png)

![Settings — Order lines: unified Candle magnet toggle with clear examples](images/2.1.9/settings-candle-magnet.png)

![US 23/5 extended session & 09:30 ET RTH B1–B81 Bar Count lock](images/2.1.9/us235-rth-bc.png)

![Focused Stop Loss card synced 1:1 with on-line ⊕ candle snap](images/2.1.9/line-editor.png)

</details>

## Version 2.1.8 (Focused Obsidian Popovers, Per-Position Shield, 1:1 Compact Ticket, 10x Faster Switching & Share Poster)

- **Focused Obsidian popovers, per-position Shield (`🛡`) & vector Crosshair (`⊕`) OHLC snap**: clicking SL, TP, position size or a pending order opens a dedicated rounded card with an anti-aliased `⊕` crosshair icon and gentle OHLC candle snap (`Shift` for free placement), holding steady without bouncing across async broker confirmations; every position line includes a `🛡` shield (`Global Rules | This Trade`) with inline global rule editing, closed-bar EMA trailing and `Step-R` profit locks.
- **1:1 Compact ticket symmetry, cross-source Magic safety & exact Tick Size alignment**: Collapsed and Expanded tickets share 1:1 quote boxes, font sizes and state logic across all 12 UI languages (including Traditional Chinese); external EA pending orders are shielded from Magic replacement during resize/reverse, all prices align to the symbol's exact `Tick Size`, and continuous self-healing keeps every visible right-side order capsule paired with its full-chart horizontal line.
- **`10x` faster chart switching, `< 10ms` hotkey lines, Replay `✂` bar cutter & Analysis Share Poster**: timeframe and multi-chart switches complete in `< 400ms`; `B / S` hotkeys project solid true-color order lines in `< 10ms`; Replay adds an interactive `✂` bar cutter and `< 1s` in-place date jumps; History and Analysis track Planned `R` discipline with built-in `Hide $ / Copy / Save report` (PNG poster + HTML/CSV debrief). Full details in the [changelog](CHANGELOG.md).

### See it work (v2.1.8)

**Nothing is sent until you press the button** — pick a side, adjust the R:R draft lines and `🕒` time-in-force on the line, then send:

![Pick Buy Limit, adjust take-profit and stop-loss drafts and expiry, then submit](images/2.1.8/draft-adjust-send.gif)

**Size from the stop & 1:1 Compact toggle** — keep risk fixed at 40 USD as the stop distance changes, and fold into the 1:1 Compact ticket anytime:

![Fixed-risk lot sizing across stop distances and 1:1 Compact ticket toggle](images/2.1.8/risk-sizing-drag-stop.gif)

**Per-position Shield (`🛡`) & Break-even with costs (`🔒`)** — customize or edit global protection inline, or lock in break-even covering commission and swap in one click:

![Per-position Protection shield and one-click break-even lock](images/2.1.8/break-even-with-costs.gif)

**Reference TP / SL & focused `⊕` crosshair snap** — keep a gray reference stop for sizing, seed or promote it in one click, and snap precisely to candle O/H/L/C:

![Gray reference brackets and focused Stop Loss card with crosshair OHLC snap](images/2.1.8/gray-ref-enable.gif)

**Instant live preview & Analysis Share Poster** — preview Light / Dark themes, `2×2` Automation Bento cards, Planned `R` history and privacy-masked (`Hide $`) performance reports:

![Settings live preview tour, clean Light Mode and Analysis Share Poster](images/2.1.8/settings-tour-live-preview.gif)

<details><summary>2.1.8 screenshots · MT5 & MT4, per-position Shield, Crosshair OHLC snap, clean Light Mode & R-discipline Analysis</summary>

![Active R:R draft zones, margin readout, split Auto-Protection pills and All-sources dock](images/2.1.8/overview-workspace.png)

![Per-position Protection shield: Global Rules | This Trade with EMA20 & Step-R trailing](images/2.1.8/chip-protection.png)

![Focused Stop Loss card with vector crosshair Pick on chart and ATR presets](images/2.1.8/line-editor.png)

![Clean Light Mode with 1:1 Compact ticket and blended Price Action gap zones](images/2.1.8/workbench-live-light.png)

![Replay player bar and History tab with Planned R discipline badges](images/2.1.8/history-source-sltp.png)

![Analysis tab with rising equity curve, win/loss ratio and Hide $ / Save report controls](images/2.1.8/analysis.png)

![OrderCanvas 2.1.8 running natively on MetaTrader 4 with active R:R zones and order lines](images/2.1.8/mt4-workspace.png)

</details>

## Version 1.16.0 (MT5 & MT4 Unified Release)

- **MetaTrader 4 & MetaTrader 5 in one package**: `OrderCanvas-Installer.exe` and `OrderCanvas.zip` now ship both `OrderCanvas.ex5` and `OrderCanvas.ex4` on Windows and macOS, sharing the same online activation and 2-account license seats.
- **Smooth wheel zoom, symbol-switch stability & 100-trade speed**: Settings wheel scrolling, K-line horizontal wheel zoom and bottom time-scale vertical wheel zoom work smoothly across Windows and Mac / Wine; rapid symbol switches no longer stall the chart, ~100-trade redraws take just `13–17 ms`, and gray reference TP / SL lines persist across timeframe/symbol switches and restarts. Full details in the [changelog](CHANGELOG.md).

## Version 1.15.2

- **Resizable Bento Settings with instant live preview**: Settings now use an obsidian 2-column Bento Grid with parent-child `Automation` cards, drag-resizable edges/corners and stepless 1 px smooth scrolling. Every switch, Light / Dark theme toggle, 16-color palette / `#HEX` pick, preset or inline `Studies` accordion adjustment **previews live on the chart, ticket, order lines and dock immediately on click** — `OK` saves, `Cancel` cleanly rolls back.
- **Three-state TP / SL & persistent gray reference lines**: turning off the ticket TP or SL switch keeps a clean gray dashed reference line (`[-2.82 USD | Enable | ×]`) — no broker TP/SL is sent, `Risk %` and `Risk USD` still calculate valid lots from the reference stop distance, and gray reference lines stay attached to filled positions and pending orders so you can drag them or click `Enable` anytime.
- **Cross-source order management, `···` compact chips & History SL / TP**: manage MT5 mobile, web, desktop (`Magic 0`) and external EA trades right on chart lines and in the order panel (while automated break-even, trailing, partial close and the cost line safely act only on this panel's and manual trades). Multiple trades share a single focus and fold secondary buttons on unfocused lines into `···`; Positions/Orders cells support inline SL/TP editing, and History adds `Source` plus closing `SL` / `TP` hit highlights.
- **Mirrored ticket side vs. same-price `⇅` reverse & comprehensive User Guide**: ticket `Buy` / `Sell` mirrors pending offsets across Bid/Ask while keeping the order type, whereas on-line `⇅` flips at the exact same price (`Limit <-> Stop`); pressing `L` / `P` on unseeded pending modes seeds the draft at market. See the new illustrated **[User Guide](docs/USER_GUIDE.md)**.

<details><summary>1.15.x screenshots · instant live preview, gray reference exits, multi-source orders & inline studies</summary>

![Instant Light theme live preview across chart, ticket and order dock](images/1.15.3/workbench-live-light.png)

![5 custom theme color roles with 16-color palette and #HEX / RGB live preview](images/1.15.3/workbench-custom-colors.png)

![Live position retaining gray dashed reference SL & TP with one-click Enable](images/1.15.3/gray-ref-brackets.png)

![Stop-Limit draft: separate Trigger + Limit lines and gray reference stop](images/1.15.3/stop-limit-trigger.png)

![Multi-order focus sync, external EA Source tag and auto-compact ··· chips](images/1.15.3/multi-order-sources.png)

![History tab: Source column, closing SL/TP hit highlights and MAE](images/1.15.3/history-source-sltp.png)

![Settings — Automation parent-child Bento cards and presets](images/1.15.3/settings-auto-bento.png)

![Settings — Studies inline accordion configuration](images/1.15.3/settings-studies-inline.png)

![Ticket set to Limit with fixed-risk sizing and the order panel](images/1.15.3/overview-workspace.png)

![Settings — Events & Sessions with selectable copyable WebRequest URLs](images/1.15.3/settings-events-urls.png)

</details>

## Version 1.14.1

**Out at break-even in one click**: the lock on a position line moves the stop to break-even (entry plus commission and swap) — green when it can; before price has got there it puts the take profit at break-even instead. With two or more positions on one side, a **cost line** marks their average break-even and takes them all out there (Shift+X by default). **Order lines**: a clock on a pending order changes its time in force; line width and each button are settings; with one-click on, × removes a take profit or stop loss at once. **Ticket**: every list opens under its own control, as wide as its words, and closes on a second click; switching between Limit, Stop and Stop Limit keeps the line where you placed it. Clicking a row in the order pane takes the chart to that trade. The guide covers the new buttons; Korean now draws with a Hangul font.

Order-line screenshots are from a Demo account; the analytics and history screenshots are from the Owner's live account. Results shown are examples, not performance promises.

<details><summary>Mac Retina screenshots · dark and light themes</summary>

![Position controls and the cost line: lock, 50%, reverse and pending-order expiry](images/1.14.1/mac-order-lines.png)

![Ticket: take-profit units with values](images/1.14.1/mac-ticket-menu.png)

![Pending order: change time in force on the line](images/1.14.1/mac-expiry-menu.png)

![Settings search: cost-line colour and its keyboard shortcut](images/1.14.1/mac-settings-search.png)

![Analysis (live account; account identifier cropped out)](images/1.14.1/mac-analysis.png)

![Light theme: position controls and the cost line](images/1.14.1/mac-light-order-lines.png)

![Light theme: the complete MT5 workspace](images/1.14.1/mac-light-overview.png)

</details>

## Version 1.14.0

**Smoother**: on a PC with several saved license keys the chart no longer stalls for 1.5 s every few minutes (a key of another account was checked online each time); a Mac start is about 2 s faster. **Look**: drop-down menus and the 1-click switch were redrawn. **Languages**: the interface language setting offers 12 languages (Beta beyond Chinese and English). **Windows installer**: names charts that still run another OrderCanvas program, which an install does not update.

## Version 1.13.1

**Replay, refined**: the player is a centred floating bar that shows the replay time; you can pan the chart while it plays; the candle countdown follows replay time. Linked sub-charts of the same symbol show the main chart's range and leave replay with it. **Settings** come in eight groups — Account and Replay are separate — and a rule's options stay visible under its switch so they can be set before it is turned on. Trade actions no longer freeze the chart while the broker answers. The first-run guide gains a replay step; the folded order panel's equity and floating P/L follow the quote; a limit or stop draft you have not touched follows the market.

**Known limitations:** replay fills at bid/ask without slippage or liquidity modelling; periods without broker ticks replay by minute. Long sessions can still slow the interface. Screenshots are from the Owner's Demo account; results shown are examples, not performance promises.

<details><summary>More 1.13.1 screenshots</summary>

![Replay: pick a date](images/1.13.1/en/replay-date.png)

![Replay settings](images/1.13.1/en/settings-replay.png)

![Automation settings](images/1.13.1/en/settings-automation.png)

![Guide: replay step](images/1.13.1/en/guide-replay.png)

</details>

![OrderCanvas 1.13.0 replay](images/1.13.0/replay-trading.png)

## Version 1.13.0

**Replay mode**: pick a date and the current chart plays the broker's history back - by tick, second, minute or 5 minutes - while the ticket and order panel trade a simulated account (starting balance, leverage and commission under Settings → Account & replay). Tick playback uses the broker's real tick history where the broker provides it. Settings now keep each automatic rule's options under its switch, and floating P/L follows the quote.

**Known limitations:** replay fills at bid/ask without slippage or liquidity modelling; periods without broker ticks replay by minute. Long sessions can still slow the interface. Screenshots are from the Owner's Demo account; results shown are examples, not performance promises.

<details><summary>More 1.13.0 screenshots</summary>

![Replay account settings](images/1.13.0/replay-account.png)

![Automation settings](images/1.13.0/settings-automation.png)

</details>

## Choose your path

| I want to... | Start here |
|---|---|
| **Trade with OrderCanvas** | [**User guide**](docs/USER_GUIDE.md) · [Features](docs/FEATURES.md) · [Installation](docs/INSTALL.md) · [Releases](https://github.com/lichunboa/OrderCanvas/releases) |
| **Reuse open MQL5 code** | [Developer guide](docs/DEVELOPERS.md) · [MIT utilities](OpenUtilities/) · [MPL indicator source](TVStudySuite/) |
| **Contribute or report a bug** | [Repository map](docs/PROJECT_STRUCTURE.md) · [Contributing](CONTRIBUTING.md) · [Issues](https://github.com/lichunboa/OrderCanvas/issues) · [Discussions](https://github.com/lichunboa/OrderCanvas/discussions) · [Security](SECURITY.md) · [Community channels](docs/COMMUNITY.md) |

**Mixed-license repository:** commercial UI and trade execution remain proprietary. [Open-source policy](docs/OPEN_SOURCE.md).

## Open source + commercial product

**What you can build from source:** [OpenUtilities](OpenUtilities/) (MIT: independent MQL5 helpers for lot sizing, candle countdown, expiry dates, row overlap and pointer/wheel maths) and [TVStudySuite](TVStudySuite/) (MPL-2.0: price-action workbench source with original-author attribution). **What remains commercial:** the OrderCanvas chart-trading panel, order-execution/UI internals, and license verification. Publishing these open components does not open-source the commercial EX5 or its licensing system. [Licensing and attribution details](docs/OPEN_SOURCE.md) · [Contributing](CONTRIBUTING.md).

## Quick start

1. **Download the unified Desktop Hub** from the [official website](https://getordercanvas.com/oc/shop?lang=en) or [GitHub Releases](https://github.com/lichunboa/OrderCanvas/releases/latest): run **`OrderCanvas-Installer.exe`** on Windows or open **`OrderCanvas Hub.app`** on macOS for 1-click MT5 & MT4 detection and installation.
2. Refresh Navigator (or restart MetaTrader 5 / 4), drag **OrderCanvas** onto a chart, and allow *Algo Trading* — fresh charts open at a comfortable leftmost `50%` shift with open Y-axis pan space, and the toolbar *Templates* menu applies optional price-action studies whenever you want them.
3. Enable online activation via `https://getordercanvas.com` (first month / 30 days free, 2 shared MT5 & MT4 seats) or paste an offline fallback key — or test every core feature in the **Strategy Tester without a key** first.

## Why OrderCanvas

MetaTrader 5 is a great execution platform, but placing and managing trades by hand is slow: a dialog for every order, lot sizes worked out on a calculator, protection edited through right-click menus. OrderCanvas moves the whole workflow onto the chart.

| Without | With OrderCanvas |
|---|---|
| A modal dialog for every order; lot size by hand | Pick a side - draft entry / TP / SL lines appear, **lots are sized from the stop distance** |
| Right-click → Modify → type prices | **Drag the order line**; pull a new TP / SL out of any order line |
| Break-even or half close needs mental math | **BE / ½ / Reverse / ×** buttons on the position line |
| Fat-finger orders | **Preview before sending**; confirmations appear next to the cursor |
| P&L analysis means exporting a report | **Analytics tab**: KPI strip, equity + drawdown, P&L distribution, win/loss, long vs short, time-of-day and weekday charts |
| Price-action studies are separate downloads | **Built-in workbench**: gaps, inside/outside bars, previous-day levels, bar count, H1/H2/L1/L2 signals |

Most MT5 trade panels draw draggable lines and size the lot from the stop. OrderCanvas does that too - the differences are in the details that cost money when they go wrong:

- **Nothing is sent until you confirm the preview.** The draft is drawn on the chart first and can be dragged; a click never trades by accident.
- **Every action is bound to the exact order it was created for** (ticket, account, symbol, magic number). If the book changed, the action is rejected instead of hitting another order.
- **Analysis lives where you trade** - a dockable order panel with history and a full strategy-report style analytics page, not an exported HTML report.

## Core features

### 1. Draft preview before sending
Choose Buy or Sell and the order is drawn on the chart first - entry, take-profit and stop-loss as light dashed lines with their quantity, type and expected P&L. Drag any of them, then confirm. Nothing reaches the broker until you do.

<p align="center"><img src="images/chip-draft.png" width="49%"> <img src="images/chip-protection.png" width="49%"></p>

### 2. Draggable order lines and position-line actions
Every position, pending order, TP and SL is a live line you can drag. Drag a TP/SL handle out of an order line to add protection. The position label carries its own actions:

- **BE** - move the stop to break-even, optionally covering commission, swap and a slippage buffer (configurable in ticks)
- **½** - partial close by a preset share (25 / 33 / 50 / 67 / 75 %); **drag it out** of the line for a staged level - towards profit a staged take profit, towards loss a staged stop loss (its tag shows the share and P/L; click it to change the share)
- **Reverse** and **×** close - both confirmed next to the pointer by default

![Order lines](images/orderlines.png)

Dragging a TP, SL or order line applies the new price when you let go (TradingView); a setting turns on a 放弃 / 确认 review instead. Clicking a line's P/L opens its editor right beside the line - SL / TP, quantity, staged levels.

<p align="center"><img src="images/staged-lines.png" width="49%"> <img src="images/line-editor.png" width="40%"></p>

### 3. Professional order ticket
- Market, Limit, Stop and Stop-Limit orders; expiry GTC / today / specific time (with a calendar)
- **Five sizing modes**: lots, margin, % of equity, risk in money, risk in % - the lot size follows the stop distance
- TP / SL as P/L money by default, or in ticks, price, % of price, pips or % of equity; reward:risk shown live
- Trade value, tick value and required margin from the broker, with the account currency
- Up to five saved order presets (type, offset, protection, expiry)

<p align="center"><img src="images/ticket-limit.png" width="38%"> <img src="images/oneclick.png" width="38%"></p>

### 4. One-click trading
Turn on *1-click* in the ticket header: a click on the Sell / Buy quote places the selected order type at once - a market order on the Market tab, a limit / stop order at the ticket's price on the other tabs - and on the Market tab the bottom action becomes *Close all* for this symbol (right-hand screenshot above). With 1-click on, close, cancel, partial close and reverse from the order lines and the order panel act at once, without a confirmation.

### 5. Order panel and trade analytics
A dock under the chart with **Positions, Orders, History, Account and Analytics**. History shows open/close times, holding time, commission, swap and net P&L; hovering a row highlights its lines on the chart. **Analytics** reads like a strategy report: a KPI strip (net P&L, max drawdown, trades, win rate, profit factor, costs), the equity curve with drawdown and a hover card per trade, then chart cards - profit structure, win / loss, P&L distribution, long vs short, by weekday, holding time and close hour - and the performance, risk and per-symbol tables. Today / 7 days / 30 days / all, this symbol or all symbols; maximise the panel to use the whole chart. Each closed trade also shows its **actual risk** - the largest floating loss while it was open (MAE) - next to the risk planned by its stop.

![History](images/1.12.3/history.png)
![Analytics](images/1.12.3/analysis.png)

### 6. Price-action workbench (built in, open source)
OrderCanvas carries **TVStudySuite**, a price-action study workbench drawn natively on the MT5 chart:

- **Moving averages & patterns** - chart EMA and a higher-timeframe EMA, opening / wick / body gaps, OO / II / IOI bars, previous-day high / low / close
- **Bar count** - numbered bars with session filter and special-number colours
- **Entry signals** - H1 / H2 / L1 / L2 second-entry labels with optional bar-close alerts

Each module, colour and size is set in *Settings → Studies → module selector*, with Inputs, Style and Visibility sections. The workbench is a MetaTrader 5 translation of three open-source TradingView scripts and is published under **MPL-2.0** - full source, license and notices in [`TVStudySuite/`](TVStudySuite). The complete indicator source ships in the package; compile it to use the workbench as a standalone indicator on another chart.

![Price-action workbench](images/1.12.3/settings-studies.png)

### 7. Risk caps and auto protection (off by default)
- **Max spread** per symbol and **max risk per trade** (% of equity, from the stop distance): when a cap is exceeded the submit button says why and nothing is sent
- **Auto break-even**: once a position is +0.5R / +1R / +1.5R / +2R in profit, its stop moves to break-even (fees included). R is the stop distance when the position was opened and is remembered across terminal restarts
- **Trailing stop**: on each closed bar the stop follows ATR(14) × k, the low / high of the last N bars, or a fixed k × R, and only ever tightens; it can start at entry or after break-even
- **Auto partial close**: once at +x R, close y % of the position
- The three switches sit in the ticket under the exits, each showing its rule (BE +1R · Trail ATR×2 · Partial 1R·50%); 「Settings ›」 opens the details
- They run while MT5 and this chart stay open (it is an EA, not a server-side stop) and act only on this panel's Magic number

<p align="center"><img src="images/ticket-protect.png" width="38%"> <img src="images/1.12.3/settings-automation.png" width="45%"></p>

## Feature checklist

Features traders usually compare when choosing an MT5 trade panel, and where OrderCanvas has them:

| Feature | OrderCanvas |
|---|---|
| Lot size from risk % / risk amount / equity % / margin | ✅ ticket, follows the stop distance |
| Drag entry / SL / TP lines; pull new SL / TP out of an order line | ✅ |
| Preview before sending | ✅ draft lines, nothing is sent before you confirm |
| One-click break-even (fees, swap, slippage buffer) | ✅ position line `BE` |
| Auto break-even at a profit multiple | ✅ +0.5R to +2R |
| Trailing stop | ✅ ATR, swing low / high or fixed R; closed bars, tighten only |
| Partial close / staged TP & SL | ✅ 25-100 %, drag ½ out for up to 3 staged TPs and 3 staged SLs; auto partial close at x R |
| One-click trading, close symbol / close all | ✅ |
| Hotkeys, single-key buy / sell, click-to-place orders and stops at the mouse | ✅ typed bindings, follow-the-pointer mode |
| Max spread / max risk per trade | ✅ |
| Pending orders with expiry, order presets | ✅ GTC / day / date (`🕒` on line), 5 presets |
| Trade history, MAE needles, AI Review & 2x HD Share Poster | ✅ manual/EA isolation, 1-click candle jump, full Hide-$ masking & `.md` export |
| Bidirectional LAN MCP (`Claude / Cursor / Codex`) & BYO LLM templates | ✅ unified Mac + Win Desktop Hub (`v4.8.0`) + canonical `.md` template import/export |
| 9-group `ⓘ` Settings, 8-step guide, 12 UI languages & `0.97s` clean unload | ✅ live preview on click, zero leftover chart objects on removal |
| Hedging, netting and exchange accounts (MT5 & MT4) | ✅ |
| Pure native MQL (zero DLL), works in the Strategy Tester | ✅ |

## More

- **Staged take profit / stop loss** - drag ½ out of a position line (profit side = TP, losing side = SL), up to three of each per position, the tag showing the share and its P/L, each closing its share automatically; shown on sub charts too and kept across terminal restarts
- **Hotkeys** - type any key or combination (B, Shift+S, Ctrl+Shift+X, F2): buy / sell at market, close, break-even, partial close, collapse; **follow the pointer** - Shift+B / Shift+S place a Buy / Sell where you click (Limit or Stop by position), Shift+L / Shift+P move the stop loss / take profit with the mouse; Shift+T cycles the order type. A left click places, a right click cancels; only a refused action shows a note. The toolbar switch turns them on / off (off by default)
- **Price box** at the right end of each order line: click to type a price, drag to move the line
- **Second charts and layouts** - the toolbar's second-chart button opens real MT5 charts of this symbol in any timeframe and tiles them in 8 layouts (for example two small charts on the left, the trading chart large on the right); each sub chart shows only its symbol and timeframe, shades the span the trading chart shows and draws compact order lines. *One chart* closes the sub charts, *Back to MT5* keeps them in MT5's window (Alt+R tiles)
- **Templates** - six presets (price action, clean, trend EMAs, Bollinger + RSI, MACD, volume) with TradingView-style 2 px indicators, or your own templates; type a name and press Enter to save one
- **Live spread** next to the toolbar (can be switched off) and an **8-step interactive first-run guide** with a small task per step (including Replay, AI Review, and Share Poster)
- **Symbol search** grouped by category and exchange, favourites, keyboard navigation
- **Chart workflow** - wheel zoom, drag to pan, `0px` real-time R:R zone tracking while dragging or scaling Y-axis, default leftmost `50%` chart shift on attach, overnight sleep anti-jump guard, candle countdown, light / dark / auto theme, and `0.97s` zero-residual clean unload
- **Interface** in **12 UI languages across core panel, toolbar, and settings controls (with full English & Chinese tactical prose)** (`ZH-CN`, `ZH-TW`, `EN`, `JA`, `KO`, `ES`, `PT`, `RU`, `DE`, `FR`, `TR`, `VI`)
- **Accounts** - hedging, netting and exchange accounts (netting partial closes use an opposite deal)

<p align="center"><img src="images/symbols.png" width="60%"></p>

## Under the hood

OrderCanvas is written in pure MQL5 - no DLLs, no external services, no network access.

- **Broker-authoritative state.** Chart lines are rebuilt from the terminal's positions and orders after every trade transaction; the panel never keeps a shadow copy that could drift from what the broker holds.
- **Exact identity for every action.** A modify, close or reverse is bound to the ticket, account, symbol and magic number it was created for; a click that arrives after the book has changed is rejected instead of acting on another order.
- **Safe cross-source boundaries.** External and manual trades carry a clear `Source` tag and can be managed manually on chart lines and in the dock, while automated break-even, trailing stops, auto partial closes and the cost line never mutate another EA's orders.
- **Fast rendering.** The ticket is drawn on a Canvas with dirty-region scheduling; order-line labels are rounded Canvas skins over native click targets. Earlier focused measurements are scenario-specific; long-session performance remains an open item, as described above.
- **DPI-aware.** Text and layout scale with the screen DPI and the interface font is chosen per platform (Microsoft YaHei UI on Windows, PingFang on macOS), so the panel looks the same on a 96-DPI Windows desktop and a Retina Mac.
- **Safety defaults.** Live accounts show a one-time risk confirmation; close and reverse confirm by default.
- **Tested.** Unit and contract tests for the domain logic, plus Strategy Tester runs on Windows and macOS across gold, FX, indices and crypto with every tick model - including visual mode.

## Download

**[⬇ Download the latest release (OrderCanvas.zip)](https://github.com/lichunboa/OrderCanvas/releases/latest)** · [All versions](https://github.com/lichunboa/OrderCanvas/releases)

The package contains the program, the recommended chart template, the embedded TVStudySuite workbench and its complete MPL-2.0 source and a one-click Windows installer. It runs in the Strategy Tester without a key; on a live or demo chart it needs a license key (free 7-day trial available). Every earlier version stays available under [Releases](https://github.com/lichunboa/OrderCanvas/releases).

## Install

Run **`OrderCanvas-Installer.exe`** on Windows or open **`OrderCanvas Hub.app`** on macOS to auto-detect your MT5 & MT4 terminals for 1-click install, updates, clean per-item uninstall, and QR LAN MCP setup (manual `MQL5/Experts` & `MQL4/Experts` copy is also supported). Refresh Navigator, drag **OrderCanvas** onto a chart, enable *Algo Trading*, and activate online (30-day First-Month Free trial) or paste an offline fallback key.
Full Windows / macOS / manual setup & LAN MCP instructions: [docs/INSTALL.md](docs/INSTALL.md) · [docs/AI_REVIEW_SKILLS.md](docs/AI_REVIEW_SKILLS.md).

## License & pricing

| Plan | Price (USD) | Accounts (MT5 & MT4 Shared) |
|---|---|---|
| First-Month Free Trial | 0 USD · 30 days | Keyless online activation |
| Monthly | 2.9 USD / mo | 2 shared seats |
| Quarterly / Semi-Annual | 7.9 USD / 14.9 USD | 2 shared seats |
| Yearly | 29 USD / yr | 2 shared seats |
| Lifetime | 46.9 USD (one-time) | 2 shared seats, including updates |

Manage licenses and self-service account rebinding at the [official website](https://getordercanvas.com/oc/shop?lang=en) or Telegram [@OrderCanvasbot](https://t.me/OrderCanvasbot). Supports Card, Apple Pay, Google Pay, PayPal, WeChat Pay, and low-fee multi-chain USDT (`BSC / Arbitrum / Polygon / TRC20`) with a 14-day refund guarantee. Every core chart feature also runs in the **Strategy Tester without a key**.

## FAQ

**Does it work on macOS?** Yes — MetaTrader 5 & 4 on macOS (Wine / CrossOver, including 4K Retina displays) and Windows are supported via the unified `OrderCanvas Hub.app` and `OrderCanvas-Installer.exe`.

**Will it touch my other EAs or manual trades?** Automated break-even, trailing stops, auto partial closes and the cost line never alter another EA's trades, and the **AI Review** workbench automatically isolates external EAs so only your manual trades are evaluated.

**Hedging or netting?** Both, plus exchange accounts. Partial closes on netting accounts use an opposite deal.

**Can I try it first?** Yes — every feature runs in the Strategy Tester without a key, and new users receive a **30-day First-Month Free** full online trial on live or demo accounts.

**Does it trade by itself?** No. It is a manual trading and analysis tool: no signals, no automated entries. Staged take-profits and break-even run only when you set them.

**Do keys survive updates?** Yes. Keys are bound to your MT5 account number, not to a version; install a new release over the old one.

## Risk notice

Trading foreign exchange, metals and CFDs on margin carries a high level of risk and may not be suitable for all investors. OrderCanvas is a trading tool; it provides no signals and no investment advice. Practise on a demo account first.

OrderCanvas is an independent product and is not affiliated with or endorsed by MetaQuotes or TradingView.

© 2026 OrderCanvas. All rights reserved. See [LICENSE](LICENSE). The TVStudySuite workbench is licensed separately under MPL-2.0 ([TVStudySuite/](TVStudySuite)).
