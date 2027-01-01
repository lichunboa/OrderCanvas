# OrderCanvas feature list (3.0.0)

**English** · [中文](FEATURES.zh-CN.md) · [User Guide](USER_GUIDE.md) · [AI Review & MCP](AI_REVIEW_SKILLS.md)

OrderCanvas is a chart-trading panel (an EA, "Utilities" category) for MetaTrader 5 (MT5) and MetaTrader 4 (MT4): order entry, order lines, position management, historical bar replay, and AI trade review in the style of modern trading platforms, right on the chart. Pure native MQL — no DLL — on Windows and macOS.

## What's new in 3.0 (covering 2.2.0 – 3.0.0)

| Area | Changes |
|---|---|
| Built-in AI Review & 2x HD Share Poster | Dedicated **AI Review** dock tab automatically isolates manual vs. external EA trades (`TVTradeJournalSpool`), delivers a 3-part diagnosis (*What worked / Costly actions / Next-day discipline*), jumps straight to the execution candle when clicking any trade row, exports UTF-8 Markdown (`.md`), and renders a 2x HD Obsidian **Share** poster with full **Hide $** privacy masking across metrics and review text |
| Unified Mac + Win Hub (`v4.8.0`) & LAN MCP | Shared Obsidian Desktop Hub on macOS (`OrderCanvas Hub.app`) and Windows (`OrderCanvas-Installer.exe`) with 1-click install/update/uninstall and local LAN/stdio MCP (`publish_ai_review` writes Claude / Cursor / Codex reviews directly back into the MT5/MT4 panel without API key fees); also supports BYO DeepSeek / OpenAI / Gemini APIs, canonical `.md` template export/import, and optional licensed daily scheduled price-action sync |
| Higher-TF (`D1/W1/MN1`) drag speed (`93x` faster) | `93x` faster `TVStudySuite` `O(1)` incremental hot path (`10.1ms -> 69.9μs`), zero idle `FlushRender` redraws on macOS Wine, and `MN1` new-bar `totalBars` boundary guard preventing pan snap-backs |
| Minimalist 9-group `ⓘ` Settings, 8-step guide & 12 UI languages | Reorganized Workbench Settings into **9 focused groups** with plain-language hover `ⓘ` bubbles; expanded the interactive first-run tour to **8 steps**; supports **12 UI languages across core panel, toolbar, and settings controls (with full English & Chinese tactical prose)** (`ZH-CN`, `ZH-TW`, `EN`, `JA`, `KO`, `ES`, `PT`, `RU`, `DE`, `FR`, `TR`, `VI`) |
| `0.97s` clean unload, `0px` drag sync & `50%` shift | `OnDeinit` removes all canvases, subwindows, and order lines cleanly in `~0.97s` with zero residual objects; dragging SL/TP or scaling the Y-axis keeps green/red R:R shadows locked at `0px` lag; fresh chart loads default to a leftmost `50%` shift freeing Y-axis pan space |
| Viewport anti-jump & macOS Wine 4K fluency | Eliminated `100k`-bar ring-buffer jumps, overnight sleep/reconnect multi-bar burst teleports, and width-reflow snap-backs via `CHART_END` anchoring + readback self-healing; added millisecond-tick scale-in MAE needles, staged percentage exit capsules, and smooth macOS Wine 4K Retina rendering |

## What's new in 2.1 (covering 1.17 – 2.1.9)

| Area | Changes |
|---|---|
| On-line `⊕` capsule snap & `Candle magnet` | Direct `⊕` crosshair button on draft, pending and live SL/TP order-line capsules (`[ 0.02 \| -25.00 USD \| ⊕ \| × ]`) snaps left-half High/Low and right-half Open/Close in 1 click (`Shift` free price); unified **`Candle magnet`** toggle under `Settings -> Order lines` |
| US `23/5` schedule & RTH `B1–B81` lock | Full US `23/5` extended-hours support (`21:00 ET` Sun open, `20:00–21:00 ET` clearing break) with Price Action RTH Bar Count (`B1–B78` cash / `B1–B81` futures) locked strictly to `09:30 ET` and selectable **`US session schedule`** (`Auto / FX 08-17 / US RTH / US 23/5`) |
| Ultra-low-latency Retina & focused popovers | `< 600ms` `OnInit` startup, zero macOS Wine Retina `OnTimer` freeze, deterministic Z-order tiers, dedicated `OrderCanvas-MT4.tpl`, and focused rounded cards (`Stop Loss`, `Take Profit`, `Position Size`, `Modify Order`) |
| Per-position Shield (`🛡`) & EMA / Step-R | Every position line carries a `🛡` shield (`Global Rules \| This Trade`) with inline global rule editing; added closed-bar EMA trailing and `Step-R` profit locks while strictly protecting external EA positions and pending-order Magic numbers |
| 1:1 Compact ticket, Cluster Pills & line guard | Collapsed and Expanded tickets share 1:1 sizing and state across 12 UI languages; dense overlapping trades fold into expandable Cluster Pills; `< 10ms` true-color optimistic lines and continuous horizontal-line self-healing |
| `10x` faster chart switches & Replay `✂` | Timeframe and multi-chart switches complete in `< 400ms` with native `▽` margin sync and persistent `»` locator; Replay adds `✂` interactive bar cutting, `< 1s` in-place date jumps and rolling real-tick streaming |
| Planned `R` discipline & Share Poster | Tracks initial `1R` risk with 6 discipline tags (`Plan`, `Run`, `Early`, `BE`, `SL`, `Over`), `Source` filtering (`All / Panel / Manual·Mobile / External EA`), and 1-click `Hide $ / Copy / Save report` (PNG poster + HTML/CSV debrief) in `Analysis` |

## What's new in 1.16

| Area | Changes |
|---|---|
| Unified MT5 & MT4 package | `OrderCanvas-Installer.exe` and `OrderCanvas.zip` ship both `OrderCanvas.ex5` (MT5) and `OrderCanvas.ex4` (MT4) with shared online activation and 2-account license seats |
| Smooth wheel & Mac trackpad | Settings wheel scrolling, K-line horizontal wheel zoom and bottom time-scale vertical wheel zoom respond smoothly on Windows and Mac / Wine Retina trackpads |
| 100-trade speed & symbol switching | Non-blocking Close all, auto break-even and trailing; order-line property caching cuts ~100-trade redraws from `200–540 ms` to `13–17 ms`, with instant symbol switching |
| Exact reference TP / SL persistence | Gray dashed reference TP / SL lines stay attached across late broker receipts, timeframe/symbol switches and restarts with zero idle disk polling |

## What's new in 1.15

| Area | Changes |
|---|---|
| Resizable Bento Settings & Live Preview | Obsidian 2-column Bento Grid with parent-child `Automation` cards, drag-resizable edges/corners (`840×520` up to full chart) and 1 px smooth wheel scrolling; every switch, theme toggle, color pick, preset and study input **previews live on the chart immediately on click** — `OK` saves, `Cancel` reverts |
| Three-state TP / SL | Turning off the ticket TP/SL switch keeps a **gray dashed reference line** (`[-1.65 USD \| Enable \| ×]`): no broker TP/SL is sent, `Risk %` and `Risk USD` still size lots from the stop distance, and gray reference lines persist onto filled positions/orders with one-click `Enable` |
| Cross-source trades & History SL/TP | Manage MT5 mobile, web, desktop (`Magic 0`) and external EA trades on chart lines and in the dock (automated rules never touch another EA's orders); added `Source` across tabs, closing `SL` / `TP` hit highlights in History, and inline SL/TP cell editing across all symbols |
| Mirrored side & `···` compact chips | Ticket `Buy` / `Sell` mirrors pending offsets across Bid/Ask keeping the order type, while on-line `⇅` flips at the exact same price (`Limit <-> Stop`); direct `L`/`P` seeds unpriced pending drafts; unfocused lines fold secondary buttons into `···` |
| Inline Studies & `#HEX` colors | `Studies` cards expand `Inputs / Style / Visibility` inline; 5 customizable theme color roles (incl. `Surface background`) with 16-color palette + `#HEX / RGB`; 2-stage 12 s auto-retracting event toasts (`T-1m` final reminder) and selectable copyable `WebRequest` URLs |

## What's new in 1.14

| Area | Changes |
|---|---|
| Break-even | The position line's **lock** moves the stop to break-even (entry + commission and swap, both counted by default) and turns green when it can; before price has got there it sets the take profit at break-even instead |
| Cost line | With two or more positions on one side, a purple dashed line at their **average break-even**, labelled like a position line; its lock takes them all out there (Shift+X by default, rebindable; its colour is a setting); asks first while one-click is off |
| Order lines | **Clock** on a pending order: change its time in force (GTC / today / 1 / 4 / 24 h, as the broker allows); line width 1–4 px; break-even, partial (shows its %) and reverse (⇅) buttons can each be hidden; with one-click on, × removes a TP / SL at once |
| Ticket | Every list opens under its own control, as wide as its words, closes on a second click; equivalent lists show each unit's value; switching Limit / Stop / Stop Limit keeps the line; an entry far from the market is refused and logged |
| Chart & order pane | Clicking a row takes the chart to that trade; » also resets the price scale; wheel over the price scale reversed |
| Interface | 12 languages (Beta beyond Chinese and English); Korean draws with a Hangul font; settings show every row, Replay above Account; ⓘ only where it explains something; the guide covers the new buttons |

## What's new in 1.9

| Area | Changes |
|---|---|
| Order lines | Dragging a TP / SL / order line **applies on release** (a review option is available); clicking a line's P/L opens its editor **beside that line**; drag 「半」 out for **staged take profit / staged stop loss** (the tag shows the share and its P/L; sub charts show them too); **compact labels** on sub charts that open on hover |
| Auto protection | Trailing by **ATR, swing low / high or fixed R**, optionally from entry; new **auto partial close at x R**; the three switches sit in the ticket and show their rules |
| Indicators & templates | Six template presets (price action, clean, trend EMAs, Bollinger + RSI, MACD, volume); **TradingView-style** indicators, all 2 px (MACD with signal line and a four-colour histogram), thin dashed price-action EMAs; no tick volume under the candles by default |
| Multi-chart workspace | Sub charts show only symbol and timeframe and may show another symbol; a **band marks the span the trading chart shows**; 「One chart」 / 「Back to MT5」; the order panel has its own pane below the indicators |
| Interface | Warm light theme, clearer on-states, icons by function, the **spread turns red** when unusually wide; **ⓘ help** next to the settings that need it (hover for the calculation) |
| Stability & speed | Order-panel repaint from ~7 ms to ~0.3 ms a frame; fixed money exits on small crypto positions (0 ticks, greyed submit) and line drags on short chart windows |
| Versioning | Two-part version numbers that match the MQL5 Market (1.9, 1.10, ...) |

## 1. Order ticket

| Feature | Details |
|---|---|
| Order types | Market, Limit, Stop, Stop Limit; pending expiry GTC / today / specific time (calendar) |
| Five sizing modes | Lots, margin, % of equity, risk in money, risk in % of equity (lot size from the stop distance); equivalents on the right |
| TP / SL | Each with its own switch; P/L money by default (account currency), or ticks, price, % of price, pips (forex), % of equity; ticks shown alongside; live reward:risk that can be **locked** (change one, the other follows) |
| Errors | An invalid field shows the reason right above it (side, broker minimum distance, money needed for the minimum lot); the chart "!" shows it on hover |
| Colours match the lines | TP caption and amount in green, SL in amber, like their chart lines; Buy blue, Sell red |
| Auto-protection switches | One row under the exits: BE +1R · Trail ATR×2 · Partial 1R·50% (your settings), click to switch, 「Settings ›」 for details |
| One-click trading | Header switch: the Sell / Buy quotes trade at market at once and the bottom button becomes Close all (this symbol) |
| Collapsed ticket | Side, type, size and submit only; order type and size mode as drop-downs |
| Order presets | Type, offset, exits and expiry, up to five (grid icon in the header) |
| Layout | Floating or docked; it **grows downward** when you switch order type (the toolbar stays put); scrolls in short windows |
| Information | Trade value, tick value, required margin (broker data); a blocked order says why on the button |

## 2. Order lines on the chart

| Feature | Details |
|---|---|
| Preview before sending | Choosing a side draws entry / TP / SL draft lines (dashed); nothing is sent until you confirm |
| Drag to modify | Drag entry, TP and SL lines; **applies on release** (TradingView). Settings can switch to a Discard / Confirm review on the line |
| Pull out TP / SL | Press the TP / SL handle on an order line and drag - no click first |
| Position label | `[size | P/L | lock | 50% | ⇅ | ×]`: break-even (commission ×2 and swap by default, an extra offset optional; take profit at break-even before price gets there), partial close, reverse, close; each button can be hidden; close / partial / reverse confirm next to the pointer unless one-click or "skip confirmation" is on |
| Staged TP / SL | **Drag ½ out**: towards profit a staged take profit, towards loss a staged stop loss; the tag shows the share and the P/L at that price (e.g. TP2 · 25% · +41.50 USD); drag the tag to move it, click it for 25 / 33 / 50 / 67 / 75 / 100 %, × removes it. **Up to 3 of each** per position; shown on every chart (sub charts too), executed by one chart per symbol; kept across restarts |
| Editor beside the line | Click a position's P/L or an order's tag: SL, TP, break-even, quantity (positions: lower = partial close, higher = add; orders: placed again at the same price with the new size), staged levels - right next to the line; the ticket stays usable |
| Price box | At the right end of each line: click to type a price, drag to move the line |
| Compact on sub charts | On a sub chart order lines show size and P/L only; the line under the pointer shows the full label; switchable in Settings |
| Price axis | Every line has its price tag on the axis; the lines of one order are linked |

## 3. Auto protection and risk caps (off by default)

| Feature | Details |
|---|---|
| R | The distance from entry to the stop when the position is first seen with a stop; fixed afterwards and kept across restarts |
| Auto break-even | At +x R (0.5-10 R, custom values allowed) the stop moves to the entry plus the ticked costs; once per position |
| Trailing stop | On each closed bar, only tightening. By **ATR(14) × multiple**, the **low / high of the last N bars** (sells add the spread), or a **fixed multiple × R**; from entry or after break-even |
| Auto partial close | At +x R close y % (of the size at that moment, rounded to the volume step), once per position |
| Economic calendar | MetaTrader's own calendar, shown like TradingView: a small icon per release along the chart bottom; **high + moderate impact** is the default (orange = high, grey = moderate, low impact filtered). **Hover** for actual / forecast / previous values and **click** for details plus the last 6 releases. High-impact releases get a toolbar warning (15 min by default), revised previous values are shown, and pausing new positions is optional. Event details work without any news sites; allowing the matching sites only adds **official release headlines** from central banks / statistics offices. |
| Max spread | New positions are refused while this symbol's spread is above the cap (closing / modifying unaffected); the toolbar spread turns red when unusually wide; clicking it opens the setting |
| Max risk per trade | Loss at the stop as % of equity; above the cap the order is not sent |
| Requirements | MT5 and this chart stay open (an EA, not a server-side order); this panel's Magic number only |
| Help | ⓘ next to each related setting, with the calculation and an example on hover |

## 4. Fast actions

| Feature | Details |
|---|---|
| Hotkeys | Typed in Settings, single keys or combinations (B, Shift+S, Ctrl+Shift+X, F2): buy / sell at market, close, break-even, partial close, collapse / expand; a cooldown prevents doubles |
| Follow the pointer | Shift+B / Shift+S: an order follows the pointer and a click places it (Limit or Stop by position); L / P: the stop / target follows the pointer (draft or newest position / order) with the P/L at that price; left click sets, right click or Esc cancels |
| Order-type cycle | Shift+T cycles the ticked types; direct keys for Limit / Stop / Market |
| Toolbar switch | Hotkeys are off until switched on from the toolbar; hover lists every key |

## 5. Workspace and chart

| Feature | Details |
|---|---|
| Toolbar | Settings, symbol search, timeframe, templates, sub charts, order panel, ticket, hotkeys, help; icons by function, icons-only mode, tinted when on |
| Template presets | Price action (factory workbench), clean candles, trend EMAs 20/50/200, Bollinger + RSI, MACD + EMA 20, volume + EMA 20; plus your own templates. A preset replaces only the indicators it added |
| TradingView-style indicators | OC EMA, OC BB, OC RSI (70/50/30), OC MACD (MACD, signal, four-colour histogram), OC Volume (candle-coloured + average), OC ATR - all 2 px and editable / removable like any indicator |
| Sub charts & layouts | Open real MT5 charts of this symbol in any timeframe, 8 layouts (e.g. two small left, large right); sub charts show only symbol and timeframe and may switch symbol; auto scale by default, with free axis, chart shift, autoscroll and back-to-latest in the timeframe menu |
| Trading-chart band | Sub charts shade the time span the trading chart shows (not when the whole sub chart lies inside it) |
| Back to normal | 「One chart」 closes the sub charts; 「Back to MT5」 keeps them in MetaTrader's window (Alt+R tiles) |
| Order panel | Own pane below the indicators: Positions / Orders / History / Account / Analytics / AI Review; sorting, totals, click row to jump to candle, hover highlights the chart lines, maximise, close all |
| Analytics & AI Review | Strategy-report KPIs, equity and drawdown with toggleable MAE risk needles, 6-way breakdown, 2x HD Obsidian Share Poster with full Hide-$ masking, `.md` export, and manual-only AI diagnosis via LAN MCP (`Claude / Cursor / Codex`) or BYO LLM API |
| Chart handling | Wheel zoom, drag pan, `0px` real-time R:R shadow sync during SL/TP drag & Y-axis zoom, default leftmost `50%` chart shift on attach, overnight sleep anti-jump guard, bar-close countdown |
| Theme | Light (warm), dark, or auto (follows the chart background); sub charts follow the trading chart |
| Spread | Live spread on the toolbar; red with a hint when well above this symbol's usual spread or above the cap |
| Price-action workbench | Built-in open-source **TVStudySuite** (MPL-2.0): EMAs, gaps, inside / outside bars, previous-day levels, bar count, H1/H2/L1/L2 signals |
| Guide & Settings | Movable **8-step first-run guide** with interactive tasks + minimalist **9-group Settings** with hover `ⓘ` bubble examples and instant live preview |
| Symbol search | Grouped by category and exchange, favourites, keyboard selection |

## 6. Safety, compatibility and performance

| Feature | Details |
|---|---|
| Account types | Hedging, netting and exchange (netting partial close by an opposite deal) |
| Live accounts | One-time risk confirmation; optional demo-only mode |
| Magic & attribution isolation | Automated rules act only on panel/adopted manual trades and never mutate external EAs; AI Review automatically isolates manual trades from external EA deals |
| Exact identity | Every modify / close is bound to ticket, account, symbol and Magic; stale clicks are refused |
| Broker is the truth | Order lines are rebuilt from the terminal's positions and orders after every transaction; no shadow state |
| Zero-residual unload | Removing OrderCanvas tears down all canvases, subwindows and chart lines cleanly in `~0.97s` without leaving orphan objects |
| Performance | Dirty-region canvas scheduling, `0px` real-time drag/scale sync, and coalesced HiDPI rendering on 4K Retina displays |
| Platforms | Windows (`OrderCanvas-Installer.exe`) and macOS (`OrderCanvas Hub.app`, Wine / CrossOver 4K); runs in Strategy Tester without a license |
| Language | **12 UI languages across core panel, toolbar, and settings controls (with full English & Chinese tactical prose)** (`ZH-CN`, `ZH-TW`, `EN`, `JA`, `KO`, `ES`, `PT`, `RU`, `DE`, `FR`, `TR`, `VI`) |
| Licence | Account-bound online activation (30-day First-Month Free trial, 2 shared MT5 & MT4 seats) plus offline fallback key verification |


## Full `v3.0.1` Visual Showcase Matrix (11 Real MT5 Workflows + Desktop Hub `v4.8.1`)

| # | Capability Domain | Source Module | Animated Showcase |
|---|---|---|---|
| `01` | Visual R:R Drag-Line Sizing (`Risk %` / `Cash` / `0px` Zones) | `TVTicketController.mqh` | `../images/3.0.1/mql5-en/01-risk-sizing-drag-stop.gif` |
| `02` | Consolidated Net Break-Even, Staged Partial Exits & `🛡` Shield | `TVTradeControllers.mqh` | `../images/3.0.1/mql5-en/02-break-even-staged-exits.gif` |
| `03` | Single-Chart Historical Bar Replay (`✂` Cut · 9 Speeds · Virtual Ledger) | `TVReplayDomain.mqh` | `../images/3.0.1/mql5-en/03-in-chart-replay-virtual-trade.gif` |
| `04` | Click-to-Locate History, Scale-In MAE Risk Needles & `2x` Report Card | `TVTradingDock.mqh` | `../images/3.0.1/mql5-en/04-history-locate-analytics-mae.gif` |
| `05` | `MPL-2.0` Price Action Workbench (`B1–B81`, `H1/L2`, `US 23/5`) & Hotkeys | `TVStudySuite.mq5` | `../images/3.0.1/mql5-en/05-pa-studies-templates-workbench.gif` |
| `06` | Built-In AI Review (Manual-vs-EA Isolation, `Expectancy E` & `2x` Poster) | `TVAiReviewDomain.mqh` | `../images/3.0.1/mql5-en/06-ai-review-locate-share-poster.gif` |
| `07` | Zero-IPC `O(log N)` Multi-Chart Same-Symbol Drawing Sync (34 Object Types) | `TVChartDrawingSync.mqh` | `../images/3.0.1/mql5-en/07-multichart-drawing-sync.gif` |
| `08` | 4-Mode Pending Order Drag-Line, `🕒` Expiry & Collapsed Floating P&L Bar | `TVOrderExpiry.mqh` | `../images/3.0.1/mql5-en/08-pending-order-drag-and-compact-bar.gif` |
| `09` | 9-Group Live-Preview Bento Settings, Daily Loss Guardrail & 12 UI Languages | `TVSettingsSchema.mqh` | `../images/3.0.1/mql5-en/09-bento-settings-riskguard-i18n.gif` |
| `10` | 1-Click 50% Partial Close, Position Reverse `⇅` & 22-Metric Account Dock | `TVDockModel.mqh` | `../images/3.0.1/mql5-en/10-account-dock-partial-close-reverse.gif` |
| `11` | Half-Candle `⊕` OHLC Magnet, Bar-Anchored Measured Move & Study Presets | `TVCandleSnap.mqh` | `../images/3.0.1/mql5-en/11-candle-magnet-measured-move-templates.gif` |
| `Hub` | Desktop Hub `v4.8.1` (1-Click MT5/MT4 Inject, Plugin-Only OTA & QR MCP) | `OrderCanvasHub.swift` | `../images/3.0.1/hub-v481-desktop-control-center.gif` |
