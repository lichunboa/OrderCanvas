# Changelog

## 3.0.0 — 2026-12-21
- **Eliminated intermittent viewport jump-and-snap-back on live auto-refresh and chart reflow**:
  - Fixed `ReflowLatestViewportOnWidthChange` mixing chart pixel width with bar count when preserving right-side whitespace (which previously snapped the chart to `▼` and bounced back on any 1 px reflow).
  - Removed synchronous post-async-`ChartNavigate` double-navigation in `NavigateToComfortableLatest` and layout settle, and calmed verification retry pacing (`2×180ms`) to eliminate 1–3 bar quantization bounce.
- **Built-in Dock AI Price Action Review Workbench (v3.0.0 Phase 1)**:
  - Integrated in-chart AI Price Action review summaries with pluggable local Skills, BYO API Token support, RAM-cached M5 context, and 1-click UTF-8 Markdown review export.
  - Added built-in `TVTradeJournalSpool` journal spooling with strict manual-vs-EA trade isolation for Desktop Hub sync.
- **Desktop Hub `v4.6.2` Dark UX & Gateway Reliability**:
  - Fixed Windows WinHTTP `Expect: 100-continue` `HTTP 502` login errors, added Select-All / Clear-All controls and native dark scrollbars for multi-terminal machines, and accelerated mobile cellular storefront loading.

## 2.2.5 — 2026-12-19
- **Staged partial-exit lines & directional candle magnet**:
  - Upgraded draft and open-trade partial TP/SL lines with live right-axis price tags, inline `⊕` candle snapping (hover the left half of a candle to snap High/Low, or the right half to snap Open/Close; hold `Shift` to place freely), and quick `25% / 40% / 50% / 75%` ratios or target-profit price calculation.
- **True in-trade Max Drawdown (MAE), Equity risk needles & Privacy mode**:
  - Accurately tracks the maximum unrealized drawdown experienced during each trade (including partial scale-ins and scale-outs) without false spikes from pre-entry or post-exit candle wicks.
  - Added toggleable **Equity MAE risk needles** on the equity curve, a clean single-layer calendar picker, symbol filters with trade counts and net P&L, and 1-click **Hide $** privacy mode (showing `%` and `R` multiples only).
- **1-click HD Trade Report Card in the chart**:
  - Click **Share Report** in the Analysis tab to preview your trade summary card right on the chart, copy a crisp 2x HD image to your clipboard, or save it locally.
- **Top right-margin slider (`10%–50%`) & Desktop Hub `v4.6.1`**:
  - Restored the draggable top right-margin slider with smooth, bounce-free new-candle tracking on 4K displays; upgraded the Windows & macOS Desktop Hub `v4.6.1` with 1-click install, update, and clean uninstall for the trade panel and automated strategies, plus automatic manual-trade sync for daily and weekly AI trade reviews.

## 2.2.4 — 2026-12-14
- **Eliminated 100,000-bar ring-buffer viewport jumps to `CHART_BEGIN` on new-bar birth & added readback self-healing guard**:
  - Replaced `ChartNavigate(0, CHART_CURRENT_POS, +diff)` relative shifts in `FollowNewBars` (`TVWorkbenchViewport`) with deterministic `CHART_END` anchoring (`0` when `|g_followFirst - endFirst| <= 2` or `<= endFirst`, and `-(int)(g_followFirst - endFirst)` when slightly left-panned with Bar 0 in view), preventing `MaxBars=100000` asynchronous history trimming from teleporting the chart back to the oldest historical bar.
  - Added global readback self-healing (`TVSafeNavigateKeepNearBar`, next-`OnTimer` secondary verification, and MT4 `TVSafeNavigateKeepNearBarMt4Raw` parity) across `FollowNewBars`, `SetWorkbenchChartSpace`, `ApplyChartPointerZoom`, `YieldPointerToNativeDrawing`, `PointerPanRelease`, and `ShiftWheelPan` to automatically snap back any abnormal terminal viewport jump in milliseconds.
- **Order-line `Minimal mode`, per-icon hover micro-interactions & clean manual trade labels**:
  - Added a **`Minimal mode`** toggle under `Settings -> Order lines` (defaulting to full uncollapsed capsules), separated pure icon cell widths from `"50%"` text widths across order and cost lines, added per-cell hover highlights and concise 1-line tooltips for `⊕`, `🛡`, `50%`, `BE`, `⇌`, and `×`, and removed redundant `M·` / `手·` prefixes on manual (`Magic=0`) trades.
- **Multi-order & Mac Wine 4K Retina fluency + Desktop Hub SemVer anti-downgrade guard**:
  - Reduced low-spec CPU / GDI and `CCanvas` rasterization overhead, coalesced HiDPI open-Dock floating P&L tick repaints, scaled viewport drift tolerance by `TERMINAL_SCREEN_DPI`, and enforced strict SemVer anti-downgrade protection across Windows and macOS Desktop Hub installers.

## 2.2.0 — 2026-12-07
- **Fixed duplicate `OrderCanvasPanel` indicator subwindow loop on closed-market / syncing `M1` charts & added automatic duplicate-pane self-healing**:
  - Matched both `"OrderCanvas Panel"` and pre-`OnInit` `"OrderCanvasPanel"` in `DockPanelAt` / `DockDeleteFromPane`, bound `g_dockWindow` immediately to `targetPane` on `ChartIndicatorAdd` before asynchronous `IndicatorSetString(INDICATOR_SHORTNAME, ...)` completes on closed-market or history-syncing `M1` charts, suppressed self-triggered `CHARTEVENT_CHART_CHANGE` rescans with a `5s` creation cooldown, and added automatic in-place cleanup of any pre-existing duplicate `OrderCanvasPanel` subwindows on upgrade.

## 2.1.9 — 2026-12-07
- **Direct `⊕` candle-magnet crosshair on SL / TP order-line capsules & Settings `Candle magnet` toggle**:
  - Added a compact anti-aliased `⊕` crosshair button segment immediately to the left of `×` (`[ 0.02 | -25.00 USD | ⊕ | × ]`) on open-position SL/TP, pending-order SL/TP, and draft SL/TP order-line capsules so you can pick candle O/H/L/C prices in 1 click on the chart without opening a secondary modal (left half of any candle snaps High/Low, right half snaps Open/Close, hold `Shift` for free price, `Esc` or right-click cancels; the `⊕` inside `Stop Loss / Take Profit` popovers remains 100% synced).
  - Consolidated candle-snap preferences under `Settings -> Order lines` as **`Candle magnet`** with a clear `ⓘ` guide: when enabled, dragging SL/TP/pending/staged exit lines near closed-candle O/H/L/C (4–6 px) gently snaps (`Shift` for free placement); when disabled, passive drag-snap turns off while clicking `⊕` on any order line or popover still explicitly snaps, persisted across restarts and aligned across all 12 languages.
- **US `23/5` (23-hour) trading schedule upgrade (effective Sun `2026-12-06 21:00 ET`) & RTH `09:30 ET` Bar Count lock**:
  - Upgraded `TVStudyClock`, `TVWorkbenchBC`, and `TVSessions` for the launch of US `23/5` trading on Nasdaq, NYSE Arca, and Cboe EDGX (`21:00–04:00 ET` Overnight + `04:00–09:30 ET` Pre-Market + `09:30–16:00 ET` RTH Core + `16:00–20:00 ET` After-Hours, Mon–Thu `20:00–21:00 ET` clearing break, Fri `20:00 ET` weekend close).
  - Anchored Price Action RTH Bar Count (`BC` Bars `1..78` cash / `1..81` futures) strictly to the US Eastern `09:30 ET` opening bell so continuous `23/5` overnight candles and non-ET broker midnights never shift RTH bar numbering, and added **`US session schedule`** (`Auto / FX 08-17 / US RTH / US 23/5`) under `Settings -> Events` while preserving classic `08:00–17:00` FX compatibility.
- **Ultra-low-latency macOS Retina engine, deterministic Z-order tiers & dedicated MT4 template**:
  - Eliminated macOS Wine Retina `OnTimer` stalls and cut `OnInit` startup below `600ms`; unified deterministic visual Z-order layers across ticket, Settings, `LOTS` input labels, and order lines; prevented false-green success toasts when broker requests are still busy; and shipped a dedicated `OrderCanvas-MT4.tpl` template alongside `OrderCanvas.tpl`.

## 2.1.8 — 2026-12-02
- **Refined Obsidian UI, focused single-purpose popovers & vector Crosshair (`⊕`) chart pick**: upgraded the ticket, Settings, per-position Protection (`🛡`), and modal cards with crisp high-contrast surfaces and smooth `50fps` switch transitions; retired the legacy multi-field edit popup so clicking SL, TP, position size, or a pending order opens a dedicated focused card (`Stop Loss`, `Take Profit`, `Position Size & Staged Exits`, `Modify Order`) with an anti-aliased `⊕` crosshair icon and gentle OHLC candle snap; `🛡` now lets you toggle between `Global Rules | This Trade` and edit global protection right inside the popover, backed by plain-language `ⓘ` examples across all 7 automation cards.
- **1:1 Expanded & Collapsed (`Compact`) ticket symmetry, 12-language fit & clean Light Mode**: aligned Collapsed and Expanded ticket states, quote blocks, and font sizes 1:1, introduced concise centered size-mode pill labels (`Lots`, `Units`, `Margin`, `% Equity`, `Risk USD`, `Risk %`) that never clip while keeping full contract sizes in tooltips and open menus, and synced all new controls across all 12 UI languages (including Traditional Chinese); fixed Price Action gap zones appearing dark or purple after switching to Light Mode or restarting, and kept live and Replay execution arrows crisp in the foreground above candlesticks.
- **Cross-source order safety, exact tick-size price alignment & self-healing horizontal order lines**: preserved saved `Panel orders only` preferences across upgrades; shielded external EA pending orders from cross-magic resize/reverse replacement while keeping exact `Magic 0` metadata on manual pending orders; aligned Entry, Stop-Limit, SL, TP, and Break-Even prices to the symbol's exact `Tick Size` across MT5, MT4, and Replay to prevent invalid-price rejections on indices and metals; and added continuous self-healing verification so every visible right-side order capsule always keeps its full-chart horizontal line intact.
- **Near-`10x` faster timeframe & multi-view switching, `< 10ms` hotkey lines, Cluster Pills & Analysis Share Poster**: cut timeframe and multi-chart layout switches from `~3.5s` down to `< 400ms`, unified the timeframe selector into the top toolbar, paired MetaTrader's native top `▽` margin triangle with a persistent translucent `»` latest-bar locator that never hijacks manual history panning, projected solid true-color order lines in `< 10ms` on 1-click and `B / S` hotkeys, grouped dense overlapping trades into expandable Cluster Pills, added a `Source: All / Panel / Manual·Mobile / External EA` filter in the dock, and integrated `Hide $ / Copy / Save report` (PNG poster + HTML/CSV debrief) directly into the `Analysis` tab.

## 2.1.7 — 2026-12-01
- **Collapsed (`Compact`) ticket inline size-mode pill layout & 12-language width guards**:
  - Fixed the Collapsed ticket inline size-mode dropdown caption (`手数（大小100）`) overflowing leftward across `[ 市价 ⌄ ]` and rightward into its own chevron when one-click trading is off: introduced concise canonical pill captions (`手数` / `Lots`, `单位` / `Units`, `保证金` / `Margin`, `%净值` / `% Equity`, `风险 USD` / `Risk USD`, `风险 %` / `Risk %`) matching `市价` font size while preserving the full contract-size label (`手数（大小100）` / `Lots (size 100)`) in hover tooltips, the dynamically sized open dropdown menu, and the Expanded ticket; removed the `UiEnglish()`-only gate in `CreateButton` / `SetButtonText`, centered captions via cross-platform `AnchorLabel` for MT5/MT4 parity, and expanded `TVI18n.mqh` `UiPreviewText` to `205` slots across all 12 locales.
- **Light Mode gap-zone rendering & single-instance `TVStudySuite` ownership**:
  - Fixed historical Price Action gap rectangles (`OPEN` / `WICK` / `BODY` in `TVStudySuite`) rendering as dark olive, charcoal, or purple blocks on white charts after switching themes or restarting the terminal: added `StudyBoxBlend` + `StudyRecolorBlendedBoxes` in `TVStudyObjects` / `TVWorkbenchPA` / `TVStudySuite` to recolor all gap zones in-place on `TVST.Bg` changes without triggering a racy `ChartSetSymbolPeriod` chart reload, published `TVST.Bg` immediately inside `ApplyTradingViewChartStyle`, deduplicated `TV_WORKBENCH_NAME` on subwindow `0`, and upgraded `RetireSupersededWorkbenchDrawings` to purge any `TVST_*` objects whose instance ID differs from `active[i]` (including pre-restart `.chr` orphans with higher IDs and `REASON_CHARTCHANGE` transitions).
- **Foreground trade execution arrows above candlesticks**: kept live `#ticket` and Replay deal execution arrows in the foreground (`OBJPROP_BACK=false`) above K-line bodies/wicks while keeping dotted deal-path connectors in the background and panel/modal layers cleanly lifted on top.

## 2.1.6 — 2026-12-01
- **Eliminated intermittent missing horizontal order lines ("capsule visible, horizontal line gone") & added runtime self-healing invariant**:
  - Fixed the `TVRenderObjects` cache-ghost race (`TVObjectFind` trusting `exists==1` without verifying native `ObjectFind(0, name)`, `BookLineCurrent` treating stale `OBJ_NO_PERIODS` or deleted native `BOOK_LINE_*` objects as current, and missed cache invalidation across subwindow/template/timeframe switches in `TVChartPresets` and `TVBookClusterDomain`).
  - Unified `SyncPreviewLine` (`TVBrokerChipBuilder`) and `TVCostLine` onto strict subwindow-`0` (`g_tvCreateWindow=0`) creation, `OBJ_ALL_PERIODS`, `OBJPROP_BACK=true`, non-`clrNONE` color, and exact price verification, eliminating `DockCovers` viewport asymmetry where right-side capsules stayed visible while their horizontal line remained hidden.
  - Added continuous self-healing invariant guards (`EnforceVisibleBookLineInvariants` + `EnforceAllOrderLineInvariants` across `OnTimer` and post-row renders) guaranteeing that whenever any right-side position, pending order, staged exit, cluster, cost, or draft capsule is visible on MT5 or MT4, its full-chart horizontal line is automatically verified and immediately repaired if deleted or hidden externally.
- **12-language UI & prompt sync (`v2.1.2–v2.1.6`)**: expanded `TVI18n.mqh` `UiPreviewText` across all 9 Beta languages (`JA / KO / ES / RU / PT / DE / FR / TR / VI`) plus explicit & automatic Simplified-to-Traditional Chinese conversion (`TVUiToTraditional`), wrapped remaining bare English alerts/markers (`OCReplayEngine`, `OCReplayProductToolbar`, `TVTicketDraftController`, `TVTradeControllers`, `TVMt4ChartBridge`) in `L(zh, en)`, and verified `0` `TVP_MARKET_ONLY` Chinese leaks.

## 2.1.5 — 2026-11-30
- **Near-`10x` faster timeframe & multi-view layout switching (`~3,500ms -> < 400ms`)**: eliminated the two synchronous `OnInit` UI-thread stalls — gated `OCReplayConsumeIntent` `SymbolSelect` behind an instant replay-intent check (`-1,518ms`) and deferred native drawing enumeration out of `OnInit` (`-1,501ms`); stripped deal markers and transient objects (`#`, `autotrade `, `OC_`, `TVTM_`) from `OrderCanvas-sub.tpl`, eliminated throw-away probe chart spawns when switching between floating multi-view layouts, and unified the `[🕒 M5]` timeframe switcher pill into the top toolbar across both single-chart and multi-chart views.
- **3-phase K-line comfortable latest-bar landing across all transitions**: retired the `10s` `TVSeriesSettled()` gate in `RestoreTimeframeView()` and `OpenAtLatestBar()` in favor of **`0ms` immediate `OnInit` anchor + reactive fast-timer post-sync settle (`TVSeriesReady()` + bar-count delta) + width-resize latest-bar re-anchoring (`单图 ↔ 双图 ↔ 四宫格`)**; fixed sub-charts and narrow multi-view panes inheriting oversized `48%–50%` right shifts while preserving user-pinned `▽` margins and immediately yielding on any manual pan/wheel gesture.

## 2.1.4 — 2026-11-30
- **100% Expanded & Collapsed (`Compact`) state-machine symmetry across Default, Position & Pending-Draft states**: retired the permanent extra summary row and `|| g_ticketCompact` close override so Expanded and Collapsed modes share identical CTA logic (`TicketCtaIsClose()` + `TicketComputedCtaSubtitle()`), balanced idle quote blocks without residual single-side highlight in one-click market mode, crisp vector dropdown chevrons, and live pending-draft subtitles (`0.02 @ 59,109.75 Limit · risk 0.59 (tot 0.05%)`) shown strictly inside the submit button when a draft order exists.
- **Eliminated button hover clipping & Compact focus-ring misalignment**: retired floating rectangular `FEEDBACK_LAYER_FILL` stamps over Ticket/Settings controls (fixing `1-click · Buy` hover slicing across the center `5.00` spread capsule) in favor of exact in-canvas rounded hover rendering ordered behind foreground spread pills, and aligned the Compact lot-input focus ring to the exact `LayoutSideY() + LayoutSideHeight() + V(12)` input row.
- **Instant `< 10ms` true-color optimistic order lines for One-Click & Hotkey submits**: added a pre-registration grace window in `RenderBrokerBook()` and upgraded `BOOK_INFLIGHT_E/T/S` to solid true-color entry/TP/SL lines (`Buy/Sell · Sending…`) flushed directly before `OrderSendAsync`, giving instant `< 10ms` visual confirmation while overseas Demo/Live servers complete `~0.7–1.0s` execution round-trips; zero-initialized `TVChipSkinSpec` in `TVCostLine.mqh`.
- **Surface-scoped zero-flicker unified component motion engine (`50fps` Ease-Out Cubic)**: scoped `MotionValue` / `MotionSeed` tweens by owning canvas (`ticket.*`, `study.*`, `prot.*`, `shell.*`, `dock.*`) so sub-pixel anti-aliased switch thumbs, order-type & Dock tab indicator bars, Settings sidebar gliders, segmented pills, and popover rim blooms animate smoothly at `20ms` intervals without cross-surface repaints or native label flicker.

## 2.1.3 — 2026-11-30
- **Retired legacy 4-field edit popup, unified Obsidian/Alabaster popover cards & vector Crosshair (`⊕`) price-pick icon**: routed all position-line, pending-line, Dock `Edit`, and staged-exit entry points to dedicated focused cards (`Stop Loss`, `Take Profit`, `Position Size & Staged Exits`, `Modify Order`), fixed `Pick on chart` cancel restoring to the focused card instead of the legacy form, unified all popovers and confirmations onto rounded high-contrast Obsidian/Alabaster shells, replaced `Pick on chart` text buttons with crisp anti-aliased `⊕` crosshair reticle icons, and suppressed overlapping native OS chip tooltips.
- **Eliminated `1.9s` `t.lift` full-chart rebuild stalls, multi-frame bitmap flicker & `< 10ms` hotkey order-line latency**: tracked owned `TVCanvas` bitmap creates/destroys in main-window object accounting so UI popovers never trigger false foreign-object full-chart rebuilds (`t.lift`); scoped modal foreground lifts strictly to the active layer's own prefix (`< 5ms`); switched canvas state transitions and Compact/Expanded toggles to crisp single-frame atomic renders; and armed optimistic order-line previews prior to disk/trade IPC so `B`/`S` hotkeys draw on-chart in `< 10ms`.
- **1:1 uncompressed Compact Ticket sizing, strict Settings modal event shield & plain-language `ⓘ` help overlays**: restored Compact Ticket quote blocks, input fields, risk summary font size, and primary CTA height to 1:1 parity with Expanded Ticket (fixing disappearing `Sell / Buy` headers after modal close); blocked clicks, scroll-wheels, and drags from leaking through Settings to order lines or K-line pan/zoom; clarified `Initial stop for new orders (entry only)` vs post-entry `Auto-management`, and rewrote all 7 `Auto-management` `ⓘ` cards with concise numerical examples on a dedicated top-layer overlay canvas.

## 2.1.2 — 2026-11-30
- **Native top shift triangle (`▽`) sync & `»` locator preservation**: retired the duplicate offset shift-marker overlay so MetaTrader's native top `▽` handle is the single source of truth; dragging the top `▽` keeps `bar 0` smoothly anchored beneath it, panning K-lines into history preserves the user's chosen `▽` margin, and clicking `»` locates straight back to the user's `▽` without resetting it.
- **Zero-popup SL/TP line dragging & Mac Wine execution responsiveness**: dragging SL/TP/Entry lines commits directly via optimistic hold + `OrderSendAsync` without opening or flashing the legacy multi-field editor (with `380 ms` post-drag click-echo suppression); coalesced `OnTradeTransaction` 7-event bursts, skipped redundant 1-click ticket canvas uploads, and excluded background `#deal` arrows from foreground z-order lifts (`t.lift`) for instant `< 16 ms` order-line response on Mac.
- **Light Mode WCAG AA contrast, Global Protection editing in `🛡`, pre-protection `1R` sync, Compact Ticket parity & Analysis-integrated Share Report**: fixed `TVMixColor` tint weights across Light Mode Position Protection and Settings (`✓ Commission / Swap` chips); enabled editing Global Protection rules directly inside the `🛡` popover (`Global Rules | This Trade`); calibrated `1R` automatically when manually adjusting losing-side SL prior to protection activation while keeping `1R` frozen post-BE/trailing; unified Compact Ticket's Sell/Spread/Buy split-capsule and localized risk summary with Expanded Ticket; and merged Share Report (`Hide $`, `Copy`, `Save report` PNG + 2K HTML) directly into the Dock `Analysis` tab.

## 2.1.1 — 2026-11-29
- **Full-stack architecture & stability governance**: migrated all `316` raw numeric `QuickOpt` references onto symbolic `TV_OPT_*` constants (`0` numeric indices remaining), added `TVStateStore.mqh` unifying restart range validation with Settings UI bounds and atomic `.tmp -> FileMove` persistence, eliminated all `345` MT4 compiler warnings (`0 errors, 0 warnings` across both MT5 and MT4), and completed 12-language UI dictionary coverage for all v2.0–v2.1 controls (`sync_i18n_catalog.py`).
- **Portal episode sharding, modular Web Workbench & offline build gate**: sharded the `279k`-line `daily-episodes.mjs` bundle into on-demand JSON shards with a bounded LRU cache (`-97.7%` cold-start heap), split the `12k`-line Web Workbench client into 6 ES modules, consolidated growth episode builders into `build-episode.py`, added Telegram diagnostics release-health & SQLite backup integrity sentinels, archived `2,351` cold evidence files (`11x` faster `git status`), and provisioned the local offline macOS MT5 compiler toolchain + unified 5-suite `verify_all.py` gate (`850` automated tests passing).

## 2.1.0 — 2026-11-29
- **5-layer modular architecture & slimmed `OrderCanvas.mq5` (`4,072 → 725` lines)**: decomposed the EA entry file into single-responsibility controllers (`TVPanelState`, `TVWorkbenchChrome`, `TVTicketSession`, `TVBrokerChipBuilder`, `TVRenderCoordinator`, `TVTicketController`), split Settings (`TVSettingsSchema` + `TVStudySettings`), Trading Dock (`TVDockModel` + `TVTradingDock`), and Replay (`OCReplayEngine` + `OCReplayProductToolbar`), and pruned retired v1.0 legacy surfaces and dead code.
- **Unified foreground layer stack (`TVLayerManager`) & entry-point event router (`TVEventRouter`)**: centralized modal/popover layering, post-lift gesture-echo immunity, twin-event deduplication, `Esc` dismissal, strict `OBJ_EDIT`-only keyboard focus tracking, and single-entry subwindow-to-chart Y coordinate normalization — eliminating `TVStudySuite` (`H1`/`L1`/bar count) z-order bleed-through, Share Poster click drops, and historical K-line jumps when clicking order-line actions over an open History dock.
- **Unified Obsidian Liquid Glass widget kit (`TVObsidianWidgets`) & focused TP / SL popovers**: standardized matte cards, specular top rims, capsule switches, preset pills, segmented controls, and framed centered `OBJ_EDIT` boxes across Position Protection (`🛡`), Order Expiry (`🕒`), Ticket Options, and Replay; simplified Position Protection to `Follow global` vs `Custom` (removing redundant banners) and split chart SL/TP chip clicks into focused `SL-only` and `TP-only` editors.
- **Deterministic 3-state K-line viewport (`FOLLOW_LATEST / CUSTOM_SHIFT / FREE_HISTORY`) & persistent `»` button**: dragging K-lines into history or shifting the latest candle left/center holds steady across live ticks without snapping back to the right edge; the `»` button stays visible as a subtle translucent arrow when aligned and glows when shifted or scrolled, restoring the comfortable latest view in one click.
- **Chart Ledger v2, Cluster Pill, Share Trade Poster & multi-source governance**: optimistic `< 16 ms` order-line projection eliminates hotkey ghost flashes; dense overlapping trades group into an expandable Cluster Pill; crypto/high-price symbols default TP/SL units to `USD` (`% Equity` equivalent); History and Analysis feature a 1-click Share Trade Poster (`Hide $`, `Copy text`, `Save PNG`); the bottom dock and `Close all` default to `All sources` with a compact `Source: All / Panel / Manual·Mobile / External EA` filter menu.

## 1.18.1 — 2026-11-27
- **Per-position protection menu, closed-bar EMA / Step-R trailing & trade governance**: added a shield button on every position line to customize or pause auto break-even, trailing stop, and auto partial close per trade; added closed-bar EMA trailing and `Step-R` profit locks; supports one-click auto-protection adoption for manual/mobile trades (`Magic 0`) while keeping other EAs' trades untouched.
- **Gentle OHLC candle snap, 1-click `Pick on chart` & quick reference brackets**: dragging SL/TP lines or clicking `Pick on chart` gently snaps near bar Open, High, Low, or Close while leaving custom prices effortless to place (`Shift` bypasses snap), applying chart picks in a single click without a second confirmation; clicking `[SL]` or `[TP]` on an unprotected trade seeds a gray reference line in one click.
- **Zero-bounce SL / TP line adjustments**: modified SL/TP lines, connectors, and reward-to-risk zones stay anchored at their new target price while awaiting broker confirmation instead of briefly jumping back to the old level.
- **Planned R:R vs. Realised R discipline & standalone HTML/CSV debrief report**: records initial `1R` stop risk and planned reward-to-risk, surfacing 6 execution discipline tags (`Plan`, `Run`, `Early`, `BE`, `SL`, `Over`) in History, Analysis, and a one-click dark HTML + CSV debrief report.
- **Daily loss alert, MT4 economic calendar & heavy-chart speedup**: added an opt-in non-blocking daily net loss alert (`Settings → Orders → Risk limits`), adaptive submit-button subtitles for wide prices, 12-language economic calendar localization (including a read-only calendar feed for self-hosted MT4 builds, keeping Market builds 100% network-free), and faster chart redraws alongside heavy Price Action studies.

## 1.17.1 — 2026-11-20
- **Self-hosted One-Click Update & copyable download URL**: added a **One-click update (`一键更新`)** button directly inside the `New version` update notice card (`TVUpdateNotice.mqh`) for self-hosted builds (`TVP_LICENSED`), downloading the new binary over the existing `https://getordercanvas.com` WebRequest channel and hot-reloading the chart automatically; registered the download URL field in the pointer edit map so clicking or dragging inside the URL box selects and copies (`Ctrl+C`) cleanly without panning the chart.
- **Replay simulated trading stability & history preservation**: fixed `TVSeriesReady()` and `TVViewportEnsure()` on Replay custom symbols so active playback and session gaps never park or hide simulated order lines and chips; preserved the virtual ledger (`.vledger`) and `History`/`Analysis` dock records across Replay date jumps, timeframe switches, and intra-minute `1 tick` / `1s` transitions without stuck closes or dropped trades.

## 1.17.0 — 2026-11-18
- **Order-line Time-in-Force (`🕒`) & cleaner ticket**: removed the redundant bottom Time-in-Force section from the ticket panel; pending orders (both live/replay drafts and placed orders) now configure expiry directly from the `🕒` button on the order line (`GTC`, `Today`, `+1h`, `+4h`, `+1d`, or custom `YYYY-MM-DD HH:MM`) with a live badge on the chip.
- **TradingView-style Replay start modes & interactive Scissors (`✂`) bar cutter**: the bottom Replay bar now combines the calendar icon, date/time readout, and mode selector (`[ 📅 Date | ⌄ ]`) without redundant symbol text, offering `Bar` (`K线`), `Date…` (`日期…`), `First available date` (`最早可用日期`), and `Random bar` (`随机K线`), complete with an interactive blue vertical cut-line, white `✂` icon, dimmed future-candle veil, and weekday/date/time pill.
- **Zero-flicker Replay calendar, `< 1s` in-place date jumps & safe exit**: redesigned the Replay date modal and popups with zero hover/edit flicker, quick-jump pills (`1D ago`, `1W ago`, `1M ago`, `Earliest`), and `< 1s` in-place date jumping (`OCReplayJumpInPlace`) without tearing down the chart; exiting Replay defers symbol restoration onto `OnTimer` and keeps `OrderCanvasWorker` alive so the panel never unloads or freezes.
- **Seamless playback speed/interval switching, rolling real-tick streaming & K-line trade markers**: changing playback speed (`0.1x–10x`), update interval (`1 tick`, `1s`, `1m`, `5m`), or chart timeframe during active playback preserves all simulated positions, pending orders, and history; real broker ticks stream in rolling 2-trading-day chunks (`OC_REPLAY_TICK_WINDOW_BARS = 2880`) so multi-week/multi-year historical dates load `1 tick` and `1s` data reliably; simulated entries/exits plot arrow markers and dashed connectors on the K-line chart; mark-and-sweep study recalculation (`StudyBeginSweep` / `StudyEndSweep`) eliminates `H1`/`H2` badge flicker over the ticket panel during playback.

## 1.16.0 — 2026-11-11
- **Unified MetaTrader 4 & MetaTrader 5 release**: `OrderCanvas-Installer.exe` and `OrderCanvas.zip` now ship both `OrderCanvas.ex5` (MT5) and `OrderCanvas.ex4` (MT4) on Windows and macOS, sharing the exact same online activation and license seats at no extra cost.
- **Smooth wheel scrolling & chart zoom (MT4 & MT5 / Mac)**: fixed Settings dialog wheel scrolling, K-line horizontal wheel zoom, bottom time-scale vertical wheel zoom, stationary-click pointer release under Mac / Wine, and high-DPI trackpad fine-scroll accumulation.
- **Symbol-switch stability, 100-trade fast redraws & MT4 layout polish**: eliminated freezes when switching symbols rapidly; order-line property caching and adaptive P&L updates cut ~100-trade redraws from `200–540 ms` down to `13–17 ms`, with crisp centered order-line labels, unclipped right-edge price badges, and full bottom dock summary bars on MT4.
- **Reliable reference TP / SL persistence & zero idle overhead**: gray dashed reference TP / SL lines stay attached to their exact trade across timeframe/symbol switches and terminal restarts, while memory-gated journal recovery removes idle background file checks.
- **Trade execution markers (`Show trade markers`)**: preserves native buy/sell execution arrows and entry-to-exit connector lines on MT5 and renders matching trade execution markers on MT4, with an instant live-preview toggle under `Settings → Interface & Chart → Chart` (enabled by default).

## 1.15.6 — 2026-11-06
- **The panel no longer stops with many trades on the chart**: with about 25 positions and orders, a pending order filling could make MetaTrader stop OrderCanvas with "array out of range in 'Canvas.mqh'" — the panel stayed on the chart but no longer reacted (seen on two terminals on the same demo account at the same moment). Every panel canvas now checks its size: an impossible size (the likely cause: width × height overflowing) is refused — the previous picture stays and the log names the canvas — instead of stopping the panel.
- **No freeze with many positions**: 一键平仓 / Close all sent one close at a time and waited for the broker after each one, so the whole chart stopped responding — 19 positions took about 18 s on a demo server, minutes when the server stalls. All close requests now go out at once and the panel keeps working (measured: 22 ms); the result line still counts closed, rejected and remaining positions, and a broker that never answers no longer locks the button (after 60 s it names what is unconfirmed).
- **Automatic break-even and trailing stop no longer block**: they also waited for the broker on every position in turn; the requests are now sent asynchronously, one at a time per position, like the manual buttons.
- **Automatic trailing with many positions reports every result**: moving ~25 stops on one bar filled the panel's table of requests awaiting the broker, and the overflow got a red "slow broker" note instead of OK. The table is 4× larger and automatic break-even / trailing leave room for your own clicks (the rest go half a second later).
- **License card: the WebRequest address is copyable**: https://getordercanvas.com sits in a read-only box like the account number, with one line saying where it goes (Tools → Options → Expert Advisors → WebRequest).

## 1.15.5 — 2026-11-06
- **Slow broker confirmations are no longer lost**: when MetaTrader's confirmation of an order arrived after 10 s (seen on a Mac demo terminal at the market open, fills 4–14 s after sending), the panel showed a red "late" warning and ignored the answer. It now keeps waiting for a minute: the normal "OK" message appears and the reference TP / SL land on the exact trade; the waiting note is amber and says the broker is slow.
- **Lighter at idle on Mac (Wine)**: the panel asks MetaTrader for the chart's docking state, size and price range far less often, and checks its own line labels every 10 s instead of every second.

## 1.15.4 — 2026-11-06
- **Reference TP / SL survive a late broker receipt**: when MetaTrader did not confirm a market or pending order within 10 s (seen on every order on Mac / Wine), the gray reference TP / SL were dropped and the filled position had none. They now stay on the new position or order, ready for Enable.
- **English fits**: the break-even confirmation reads "Exit at break-even?" (it was cut) and "1 position"; the late-receipt note is shorter; a Limit / Stop button no longer repeats the symbol, so the risk percentage fits.

## 1.15.3 — 2026-11-06
- **English interface fits**: the toolbar's `Templates` and `2nd chart` buttons widen to their caption (they read `Tem…` / `2nd …`); Settings texts that were cut now fit — the WebRequest hint, the session tags (`Tokyo` / `London` / `New York`), the colour roles (`Accent`, `Cost line`) — and study cards wrap between words; the pending-order expiry header, the cost-line confirmation and the order-type hints are shorter; the reference TP / SL chip reads `Enable` (it said `On`).
- **Ticket button**: pending orders read `LMT` / `STP` like `MKT`, so the risk percentage stays on the line.
- **Order panel**: `P&L %` shows `0.00%` instead of `-0.00%` for a tiny loss.
- **Studies**: the bar-count card and the classic preset describe what they do without naming a third-party author.

## 1.15.2 — 2026-11-05
- **Resizable Bento Settings with instant live preview**: redesigned Settings into an obsidian-black 2-column Bento Grid with parent-child `Automation` cards, drag-resizable edges/corners (`840×520` up to full chart), and stepless 1 px wheel scrolling. Every switch, Light / Dark theme toggle, dropdown, color pick, preset, group reset and study parameter now **previews live on the chart, ticket, order lines and dock immediately upon click** (no separate Preview button); `OK` saves to disk while `Cancel` / `×` / `Esc` reverts cleanly without mutating live positions during preview.
- **Three-state TP / SL & post-fill gray reference persistence**: turning off the TP or SL switch on the ticket keeps a clean gray dashed reference line (`[-1.65 USD | Enable | ×]`) — orders are sent without a broker TP / SL while `Risk %` and `Risk USD` still calculate valid lots from the reference stop distance; gray reference lines persist onto filled positions and pending orders (and across refused reverse rollbacks) so you can drag them or click `Enable` anytime to transmit a real broker SL / TP (`×` removes).
- **Trades from other sources, inline SL / TP cells & History SL / TP column**: positions and orders placed on MT5 mobile, web, desktop (`Magic 0`) or by other EAs can now be managed on chart lines and in the order panel (`Settings → Orders → Manage trades from other sources`, on by default; automated break-even, trailing, partial close and the cost line never alter another EA's trades). Added a `Source` column across Positions, Orders and History, closing `SL` / `TP` columns with hit highlights in History, and inline SL / TP cell editing across all symbols.
- **Mirrored ticket side vs. same-price `⇅` reverse & faster draft workflows**: clicking `Buy` / `Sell` on the ticket in Limit, Stop or Stop-Limit mode mirrors the offset across Bid / Ask while keeping the order type intact, whereas `⇅` on the chart order line reverses at the exact same price (`Limit <-> Stop`); pressing `L` / `P` on unseeded pending modes seeds the entry draft at market with live SL / TP follow; editing any field while neutral auto-opens the chart draft line; localized the Stop-Limit trigger tag (`触发价` / `Trigger`).
- **Multi-order focus sync & `···` auto-compact chips**: chart order lines, the bottom dock, the inline editor and hotkeys share a single focused trade; when two or more trades sit on the chart, unfocused lines fold secondary buttons into `···` until hovered, clicked or selected.
- **Inline Studies accordion, 5 custom `#HEX / RGB` theme colors, two-stage reminders & copyable URLs**: `Studies` cards expand `Inputs / Style / Visibility` inline without sub-page navigation; 5 theme color roles (adding `Surface background`) support a 16-color palette plus `#HEX / RGB` input; top-right event/session toasts merge simultaneous releases, auto-retract after 12 s (pause on hover) and re-appear at `T-1m`; `WebRequest` URLs sit in selectable read-only boxes for `Ctrl+C`.
- **Sizing, activation & Windows installer polish**: standardized percentages on live `% equity`; preserved TP / SL levels across unit switches even when lot size is temporarily invalid (with clear minimum-lot money hints); added live online/offline activation progress and actionable error reasons; upgraded the Windows installer with Select All / Deselect All toggle, `Copy website`, portable `MQL5` + `AppData` sync, and per-step write verification.

## 1.14.1 — 2026-11-01
- **Average-cost line**: with two or more positions on one side, a dashed line at their combined break-even price, labelled like a position line ([lots | P/L | BE], price on the scale). BE (or its hotkey, Shift+X by default and changeable in Settings) sets every position to exit there; with 1-click off it asks first. Its colour is a setting.
- **Pending orders**: a clock button on the order line changes its time in force (good till cancelled, today, 1 / 4 / 24 hours) where the broker allows it.
- **Order lines**: line width 1-4 px; the BE, partial-close and reverse buttons can each be hidden; the partial button shows its percentage (50%); reverse is an ⇅ icon; staged TP / SL tags sit next to the position labels.
- **Drop-downs**: every list on the ticket is the same component: it opens under the control you clicked (above it when there is no room), as wide as its words, and a second click closes it; equivalent lists show each unit's value. The caption you click lights up only around itself.
- **Break-even**: the button is a lock, green when the stop can move to break-even. Before price has covered entry and costs, it sets the take profit at break-even instead (asks first while 1-click is off); the same for the hotkeys. Swap now counts in the break-even price by default.
- **1-click**: × on a TP / SL line removes it at once.
- **Order types**: switching between Limit, Stop and Stop Limit keeps the line where it is; from Market (or with no side yet) the line appears at the market.
- **Guard**: an entry price nowhere near the market (a BTC stop line once landed at 679.86) is refused and the line put back at the market; the event is written to the diagnostics log. Dragging an order line past the edge of the price chart stops at the edge.
- **New-user guide**: the lock / 50% / ⇅ buttons, the cost line, the pending-order clock, Shift+X and the order panel's jump to the chart.
- **Order panel**: clicking a position, order or history row brings that trade to the chart-shift line (where the newest bar sits).
- **Chart**: » also returns the price scale to automatic; the mouse wheel over the price scale is reversed (up stretches).
- **Settings**: Replay sits above Account; no "Advanced" fold - every row is shown; the ⓘ appears only where it explains how a setting acts.
- **Korean**: the interface uses a font with Hangul (Malgun Gothic on Windows); without one, the language list names it "Korean" instead of drawing blank space.

## 1.14.0 — 2026-10-31
- **Look**: drop-down menus get a soft shadow, rounded corners and a clear accent on the chosen row; the 1-click switch is a rounded pill, solid blue when on.
- **Faster start**: drawings left by an earlier study workbench are removed by name instead of reading every object on the chart (about 2 s less per start on a Mac; the rest of a cold start is MetaTrader loading the chart).
- **No 1.5 s freeze every few minutes**: on a PC with several saved license keys, a key that belongs to another account was asked online at every 5-minute check; a denied key is now asked hourly, and once one key is valid the others stay offline.
- **Interface languages**: the language setting offers 12 languages; beyond Chinese and English they are Beta - common words are translated and everything else stays in English.
- **English ticket**: the 1-click switch no longer shows a stray square on its left.
- **Remote Desktop**: when the screen changes under a running panel (connecting with Remote Desktop), the panel rebuilds itself instead of drawing value fields above their frames.
- **Windows installer**: lists charts that still run another OrderCanvas program (for example a test copy) - those are not updated by the install; a support log is written to %LOCALAPPDATA%\OrderCanvas\installer.log.
- **Diagnostics**: each start logs how long each start-up step took, and a timer run of 80 ms or more names its slowest part.

## 1.13.1 — 2026-10-31
- **No freeze on trade actions**: market and pending orders from the ticket, and modify, break-even, partial close, close and cancel on a single order or position, are sent without waiting on the chart; the result shows when the broker answers (about half a second on a Demo account), and a second click on the same order while it is in flight is refused. Reverse, close-all and automatic management stay sequential.
- **Replay player**: Replay sits after Hotkeys in the toolbar; the player is a centred floating card; the chart keeps a manual pan during playback; a historical candle countdown follows the replay clock (second by second in 1 second mode).
- **Linked charts in replay**: sub-charts of the same symbol show the main chart's range band and leave replay with it, keeping their own timeframe.
- **Settings**: eight groups - Account and Replay are separate; a rule's options stay visible under its switch (muted while it is off) so values can be set before turning it on.
- **Onboarding**: a seventh guide step introduces replay mode and the virtual account.
- **Wheel zoom**: queued zoom steps are applied by the timer as well, so zooming stays responsive in live and replay charts.
- **Order panel and drafts**: the folded order panel's equity and floating P/L follow the quote; a limit or stop draft you have not typed, dragged or saved follows the market instead of ending up on the wrong side.
- **License check**: the online check runs at most every five minutes per key and account, and never on the replay chart, so entering or leaving replay does not wait on the network; license dates use the broker clock, also in replay.

## 1.13.0 — 2026-10-30
- **Replay mode (new)**: toolbar 「Replay」 → pick a date and the current chart plays history in place - no extra window. The broker's M1 history for the period is downloaded and checked first; the symbol keeps its name. Update every tick, second, minute or 5 minutes at nine speeds; tick and second playback use the broker's real ticks, downloaded in the background without freezing the chart. ✕ returns to the live chart.
- **Simulated trading in replay**: the ticket trades as usual (market, limit, stop, stop-limit, TP/SL, break-even, partial close, reverse) and the order panel shows the simulated account's positions, orders, history and statistics. Gaps fill at the open; below 50 % margin level positions are stopped out. Settings → Account & replay sets the starting balance, leverage and commission per lot, or resets the account. The real account is untouched.
- **Settings hierarchy**: each automatic rule's options sit indented under its switch and open when it is on; Automation is grouped into Break-even, Trailing stop and Partial close. Event alerts, order-line display and hotkeys follow the same pattern. Manual and automatic partial-close shares are named apart.
- **Floating P/L follows the quote**: order-line P/L and the order panel's positions, balance and equity refresh with the price (about every 0.25 s) instead of the once-a-second timer.
- **History refresh**: changed history rows redraw promptly.
- With 「Toolbar icons only」 the Replay button is an icon too; the Market build's settings text no longer mentions the own channel.

**Known limitations:** tick playback depends on the broker's tick history; periods without ticks replay by minute. Replay fills at bid/ask without slippage or liquidity modelling. Repeated order changes or long sessions can still slow the interface; that work continues.

## 1.12.3 — 2026-10-25
- **Text and Mac markers**: regular font weight and the earlier quote size keep the ticket compact; the letters inside session and economic-event markers fit their boxes on Retina displays.
- **Theme changes**: the study workbench recolours gap zones while the market is idle, without waiting for a new quote. Study group names and descriptions follow the interface language.
- **Rendering cost**: reuse text line-height measurements and remove redundant font changes in the order panel.
- **Trading panel and order panel redesign**: each analysis figure in its own rounded card, the account strip shows names and values apart, taller table rows with dividers; quote blocks, TP / SL captions and the auto-protection chips use one colour set. Dark and light themes.
- **History shows a close at once**: a close filled after the last quote used to appear only after the next trade.
- **Larger text no longer overflows**: the order panel's tabs, filters, table head, rows and totals, and the order-line labels on the chart, grow with the text size.
- **No more "see-through" panels**: with MetaTrader's "Chart on foreground" on, bars were drawn over the panels; the panel now switches it off.
- **Settings**: Orders, Automation, Events, Hotkeys and Account each show only their own settings, with a short explanation and scope; every group has "Reset this group" (that group only); an open list closes when you click elsewhere; the search box types from the left and is readable on the light theme.
- **Your own colours**: Settings → Interface → Advanced → Colours: accent / buy, sell / loss, profit / take-profit and stop-loss (saved per theme).
- **Trading panel**: the gear in the panel's header is now the collapse / expand icon (Settings stays on the toolbar); menus share one look and highlight under the pointer, fields no longer show through them; the auto-protection chips react to the pointer; switches slide.
- The order panel's column help is a small box under its column; help that only repeated the column name is gone. The installer no longer lists one MetaTrader twice.

**Known limitation:** repeated order changes or long sessions can still make the interface slower. Further work on session state and object-cache lifetime is pending. If a slowdown persists, use Settings → Account → Send diagnostics to help reproduce it.

## 1.12.2 — 2026-10-23
- **New-version notice**: when a newer version is out, the toolbar shows "New version x.y.z"; click it for what's new and how to update. Checked at most once a day on the online-activation site (`https://getordercanvas.com`, nothing extra to allow); only the version record is read - no license key or account is sent. No pop-up, no effect on trading, and nothing is shown if the check fails.
- **Sessions and economic events in one row**: the Asia / Europe / US markers and the economic-event icons along the chart bottom now share one row to save space; markers that would meet step aside, and both keep their hover text.
- **Market holidays**: on the main Tokyo, London and New York holidays (Christmas, New Year's Day, Thanksgiving, Japan's Golden Week...) the row shows "H" (休) for that market, with no open / close markers and no 5-minute reminder that day. Holidays are calculated by rule for every year.

## 1.12.1 — 2026-10-23
- **Windows installer**: the package now has `OrderCanvas-Installer.exe`. It lists the MetaTrader 5 terminals on the PC (running ones in bold, those with OrderCanvas already ticked); tick and click Install, and each terminal shows its result and the next steps. Portable terminals are listed too (or add one with "Add MT5 folder…"). It only copies the program and template - no PowerShell, MT5 is not closed and no setting is changed. `Install.bat` stays for PCs whose security software blocks the EXE.
- **Session and economic-event markers**: an outline with text in the same colour on the chart background instead of a coloured fill; volume bars and grid lines no longer cross the text.

## 1.12 — 2026-10-22
- **Online activation**: allow `https://getordercanvas.com` in MetaTrader's WebRequest list and click *Online activation* on the license card - no key to copy. The offline activation key still works without any network. Expiry follows the broker's server date; after it, new positions are blocked while existing positions and orders stay manageable until they are closed.
- **Much smoother on a new installation**: nothing in the panel waits for MetaTrader's downloads any more. The economic calendar, the order panel's analysis and timeframe switches used to freeze the panel while history or calendar data arrived (3-25 s after installing, up to 2 minutes when first opening D1 / H4); they now load in the background.
- **MetaTrader's own dialogs stay open**: adding an indicator no longer closes the indicator or chart-properties dialog; the order panel moves back to the bottom with your next click on the chart.
- **Economic events**: MetaTrader's calendar, high + moderate impact by default, from 14 days back to 90 days ahead (moderate within 30 days); meetings and speeches are square icons. Official central-bank / statistics headlines load only when you open an event's details.
- **Trading sessions**: Asia / Europe / US opens and closes along the chart bottom (Tokyo 09:00-18:00, London and New York 08:00-17:00 local time, daylight saving included) and a toolbar reminder 5 minutes before. Settings → Trading → Economic events.
- **Sub charts**: order lines no longer turn blank after a theme or timeframe change; the onboarding guide shows on the trading chart only.
- **Diagnostics**: Settings → General → Diagnostics → *Send* sends the log straight to us (no passwords, positions or prices); after a severe freeze it is sent automatically (switchable there).
- Chart hints sit at the top right instead of over the ticket and stay readable with a light panel on a dark chart (so do the spread and license days); the drawing hover hint is gone. The package installs a single `OrderCanvas.ex5`; install notes are four short steps.

## 1.10 — 2026-10-19
- **Your chart stays yours**: a new installation adds only the ticket and order lines - no recolouring, no ATR / EMA, no workbench. OrderCanvas's look and studies are one click away in the toolbar's *Templates* menu (the guide shows it). Upgrades keep the chart as it was. Install: drag OrderCanvas from the Navigator onto a chart.
- **Faster, lighter**: a timeframe switch no longer reads every chart object and keeps the workbench it already has (one calculation instead of two) - on a Mac 0.2-1 s instead of 2-7 s; sub charts open without the main chart's objects; per-second work cut (order panel, pane captions, text measuring, chart-shift marker), so MetaTrader's own windows drag more smoothly under Wine.
- **One-click** places the selected order type: market on the Market tab, limit / stop at the ticket's price on the other tabs; *Close all* is the bottom action on the Market tab only.
- **Hotkeys with several orders**: L / P act on the order nearest the pointer; its line is drawn thick and the floating text names it. Hotkeys also work while a drawing is selected.
- **Position / order editor**: Confirm stays grey until something changes; a click on the empty chart closes an unchanged editor; Discard and Confirm share one row.
- **Bar count per timeframe**: on M5 only by default; Settings → Bar count → Visibility picks the timeframes.
- **Drawings**: inside a Fibonacci or channel the chart pans (only its lines and handles move it); a press near a selected drawing's handle never moves the chart as well.
- **Order lines**: a label stacked away from its line has a thin leader to it; labels re-align after the price scale is dragged; 2 px lines in the light theme.
- **Reward:risk** always shown (lock visible and unlockable, rounded box); the field side text sits level with the values; only 「Settings ›」 opens the auto-protection settings.
- Signal alerts follow the chart theme with a colour bar (buy / sell / gap); the bar countdown ticks every second; the 锁定 label no longer stays on the chart with the ticket collapsed; the price-action badges no longer cover the ticket after a restart.

## 1.9 — 2026-10-17
- **Leaner ticket**: no section titles; take profit / stop loss are always shown, and the rarely used rows (time in force, required margin) sit behind one small arrow at the bottom, closed by default. Only 「Settings ›」 opens the auto-protection settings, and that row has more room above the button.
- **Reward:risk always shown**: the row stays in place before a side is picked, so a locked ratio stays visible and can be unlocked; switching TP or SL off releases the lock. The ratio box is rounded and turns blue while locked; the grey tick / USD text sits level with the field values.
- **Sub charts open faster**: the template no longer carries the trading chart's ~460 panel and study objects, so the new chart starts clean (no drawings of the old timeframe for a second).
- **Onboarding guide refreshed** for this release (typed ratio, error reasons above the fields, auto-protection switches, the price-box editor with size, the default keys incl. L / P, EMA 20 / 200, larger pane legends).
- **Version numbers match the MQL5 Market**: from this release the version has two parts (1.9, 1.10, …), the same number the Market shows.
- **Multi-chart layouts rebuilt**: the layout area is measured on a freshly opened chart, so layouts fill MetaTrader's chart area instead of coming out small; the trading chart takes 68 % in the "large + small" layouts. Leftover 副图 close instead of piling up behind the layout. After resizing MetaTrader, press 「原生停靠」 and pick the layout again.
- **Order panel below the indicators**: positions, orders, history, account and analysis now sit in their own pane under ATR instead of covering the bottom of the price chart.
- **Sub charts are minimal**: a chart opened by 「副图」 or a layout shows its symbol and one timeframe button only - no order panel, no badges - at the normal toolbar size, and may show another symbol. While a layout floats, the trading chart gets the same button: it opens M1 … MN plus chart shift, MetaTrader autoscroll and "back to the newest bar", because MetaTrader's own buttons do not work for floating windows.
- **Follow the pointer**: moving the stop loss / take profit of a position or order shows the P/L at the pointer.
- **Take profit / stop loss default to P/L** in the account currency, with ticks as the equivalent on the right. A ticket still on the old tick default switches once; order presets keep the unit you chose.
- **Ticket header**: the ··· menu is replaced by a gear that opens Settings → Trading, which now holds the order-line display switches (positions and orders on the chart, draft lines for market orders, P/L amounts on the lines). The grid icon still opens the order presets.
- **Collapsed ticket**: order type and size mode open a drop-down list instead of cycling on each click.
- **Template presets**: the 模板 menu offers six starting points - price action (the default workbench), clean chart, trend EMAs 20/50/200, Bollinger + RSI, MACD and volume. They use MetaTrader's own indicators, which stay editable and deletable.
- **Sub charts show where the trading chart is**: a shaded band marks the trading chart's visible time range on the other charts; sub charts start on auto scale, with a free-axis switch in the timeframe menu.
- **Stronger colours**: warmer, more contrasted light theme, clearer on-states for switches, coloured Sell / Buy before a side is chosen, a darker chart grid, a finer spread capsule between the quotes.
- **Spread warning**: the toolbar spread turns red when it is well above this symbol's usual spread (or above your cap); clicking it opens the spread-cap setting. Nothing is blocked unless you set a cap.
- **TP / SL straight from the line**: press the TP or SL handle on an order line and drag - no click first.
- **Staged take profit and stop loss**: drag 「半」 (partial close) out of a position line - towards profit for a take-profit level, towards loss for a stop-loss level - for the configured share; click a level's tag to change its share (25 … 100 %). A plain click on 「半」 still closes the share at once.
- **Position editor beside its line**: clicking a position's P/L (or an order's tag) opens the editor right under that line; the ticket stays usable.
- **Auto protection**: the trailing stop can follow ATR(14), the low / high of the last N bars, or a fixed multiple of R, and can start at entry instead of after break-even; an optional auto partial close takes a share off once at +x R.
- **Dragging a line applies on release**, like TradingView: no editor pops up (a setting brings back a 放弃 / 确认 review on the line). Clicking a line's P/L opens its editor beside the line.
- **TradingView-style preset indicators**: MACD with signal line and a four-colour histogram, RSI 70/50/30, Bollinger Bands, candle-coloured volume, EMAs and ATR - all 2 px; the price-action EMAs stay thin and dashed. Tick volume no longer shows under the candles unless you pick the volume preset.
- **Auto protection in the ticket**: under the exits, 保本 / 追踪 / 分批 switches showing their rules, with 「设置 ›」 for the details.
- **Toolbar icons by function** (ticket, order panel, templates, charts, hotkeys, help); 「还原单图」 closes the extra charts, 「放回 MT5 窗口」 keeps them.
- **Ticket**: grows downward when you switch order type (the toolbar stays in place), a closer submit button, TP / SL captions in the colours of their lines.
- Faster order panel: its window place is read once a second instead of on every repaint.
- Fixed: TP / SL in money on a small crypto position (BTC 0.01 lot) showed 0 ticks and greyed out the submit button; a line drag on a short chart window was not applied.
- **Compact order lines on sub charts**: size and P/L only; the line under the pointer opens into the full label (switchable in Settings → Trading).
- **ⓘ help in Settings** for auto protection, break-even costs, partial close, risk caps and the order-line options: hover for the calculation and an example.
- The factory template no longer shows tick volume and draws ATR 2 px, so a new installation looks the same everywhere.
- **Economic calendar** (MetaTrader's own), TradingView style: a small icon per release along the bottom of the chart - hover for its time line and a short card (actual / forecast / previous), click for the details and the latest releases. The toolbar warns ahead of a high-impact release and shows the actual value for 3 minutes after it; an optional pause of new positions around releases (off by default).
- Sub charts follow a template or preset applied on the trading chart; indicator panes keep a sensible height (the weights are rewritten, separators stay draggable).
- Staged levels can be dragged again after they are placed; the Settings help opens as a readable card.
- A first install on a 0.01-tick crypto symbol starts with exits of at least 0.1 % of the price (they were inside the broker's stop level).
- Fixed (license card, English): the hints and the "key not valid" message were cut off.
- **Staged levels**: the tag shows the share and what the level books (TP2 · 25% · +41.50 USD) instead of the lots twice; up to 3 staged take profits **and** 3 staged stop losses per position; the levels show on sub charts too, and only one chart per symbol executes them (no double closes with several charts open).
- Thin dashed price-action EMAs again by default. A dashed or dotted style sets the width to 1 (MetaTrader draws wider lines solid), a wider line switches to solid - with an ⓘ note.
- Fixed: a line style picked in Settings was switched back by the value in the width field; a dialog frame could stay on the chart as an empty box; bar counts and H1 / L1 badges could cover the ticket; 「还原单图」 could leave one sub chart open.
- **Fixed a freeze of MetaTrader on the Mac** when workbench settings (e.g. the EMA style) were applied: the study suite read the chart colour while the panel replaced it, and the two waited on each other. The panel now hands the colour over.
- Calendar: MetaQuotes' own verdict on each release (good / bad for the currency) colours the actual value, a revised previous value is shown, and a new actual value appears within about 2 seconds of MetaQuotes publishing it.
- **Installers**: Windows `Install.bat` no longer uses PowerShell (security software blocked or redirected it) and explains an un-extracted zip, a missing MT5 and a portable MT5 (drag its folder onto it); new `Install-Mac.command` for MetaTrader 5 for Mac, broker Mac apps and CrossOver; package file names are plain ASCII.
- **Official releases (GitHub / shop builds only)**: a calendar icon's details list the latest release titles of the matching central bank or statistics office (Fed, BEA, Census, ECB, BoE, BoJ, BoC, SNB, RBNZ) - their public RSS only: free, long-lived, no account. Allow the sites the card lists once under Tools → Options → Expert Advisors. The MQL5 Market build contains no network code.
- **Lockable reward:risk**: click 「Lock」 beside Risk/Reward; then changing the TP or the SL (typed, dragged, or with L / P) sets the other by the ratio. The ratio itself can be typed (2 or 1:2): the take profit is set from the stop distance, and with the lock on it becomes the locked ratio.
- **Larger pane legends**: ATR, RSI, MACD and Volume panes show their name and current value in the ticket font, values in their line colours (over MetaTrader's small caption). A lower pane that comes back at MetaTrader's default half height after a restart is made small again.
- **Order editor**: Confirm right after typing a size is no longer taken as Discard; Confirm with nothing changed just closes; buttons light up under the pointer.
- **Cancelling a pointer-follow restores the draft**: a right-click or Esc during Shift+E / Shift+B / Shift+S / L / P puts the entry and exits back.
- The official-news sites must be added by hand (MetaTrader keeps the allowed list encrypted; no program can write it): Settings → Trading lists the ones for the chart, the package README lists them per currency.
- **Change a pending order's size**: in the order editor, a new quantity places the order again at the same price, TP / SL and expiry (MetaTrader cannot change an order's volume); if the new size is refused the original comes back.
- **Errors say why**: an invalid field shows its reason above it (e.g. "A buy limit goes below the price; to buy a breakout use Stop", "Too small: the minimum 0.01 lots needs 8.17 USD at this stop"), so does the "!" on the chart; rejected modifications are explained in plain words and stay up for less time.
- **Follow-the-pointer TP / SL**: P (target) clicked on the other side of the entry sets the stop, L the other way round; the hint is just "Stop loss 81,623 · -1.18 USD" and MetaTrader's object tooltip is gone.
- EMA defaults: EMA 20 and EMA 200 of the chart, all thin dashed; the preset EMAs are dashed too.
- Signal alerts are short and translated: "Down body gap · BTCUSD M5 · 07:35".
- Fixed: with the ticket hidden, calendar icons and staged tags did not react to clicks; Shift+E no longer turns a limit into a stop by itself.

## 1.0.8 — 2026-10-17
- **Second charts and multi-chart layouts**: the toolbar 「副图」 button opens real MetaTrader charts of this symbol (any timeframe, from this chart's template, order panel hidden) and arranges them in 8 layouts, including two on the left with this chart large on the right. 「原生停靠」 docks every chart back so MetaTrader's own Window → Tile (Alt+R) works; other OrderCanvas charts can follow this chart's symbol.
- **Templates in the toolbar**: 「模板」 lists the factory OrderCanvas preset and your own templates - apply, replace, rename, remove; type a name and press Enter to save.
- **Light theme and Auto**: one palette for the whole panel; Auto follows the chart background. Drawing colours that MetaTrader picks for dark charts switch to darker twins on a light chart.
- **First-run guide**: six short steps, each with a try-it task, next to the ticket; reopen it from the toolbar.
- **Actual risk per trade**: history and analytics show the largest floating loss of each trade (MAE) next to the planned stop risk, plus initial-stop risk, R statistics, trades without a stop and commission / swap totals. Positions show P&L at stop, R and distance to price; the account tab shows exposure, open-stop risk and a 30-day daily P&L chart.
- **Live spread** after the toolbar (Settings, on by default).
- **Custom values**: numeric trading settings offer 「自定义…」 to type any number.
- **One-click trading** (or 「不再确认」) now also closes, cancels, partially closes and reverses at once from order lines and the order panel, with no confirmation dialog.
- **Follow the pointer**: left click places, right click cancels (MetaTrader's chart menu stays closed); a cancel gives the ticket back its side and order type and clears the draft lines. Esc works with a Chinese input method. Success messages are gone - the line is the feedback; failures still show.
- The chart follows new bars from where you left it (TradingView); a » button returns to the newest bar. Double-click on the price scale = auto scale.
- The toolbar is folded to icons by default; the license badge is short (days left, details in the tooltip).
- Faster: idle CPU use dropped from about 30 % to about 2 % in our tests (an object-cache overflow made every redraw synchronous); the 历史 tab no longer freezes while MetaTrader downloads tick history.
- Fixed: switching timeframe could leave a black chart or scroll into the empty future.
- Fixed: analytics % was meaningless for an account funded inside the selected range.
- Fixed: confirmation dialogs could appear under order chips, and their frame could lag behind the text.
- Fixed (light theme): the collapsed ticket's captions were white on white.
- MQL5 Market build: English-only input captions, as the Market requires.

## 1.0.7 — 2026-10-15
- **Sharper text**: the ticket, the order panel (positions, orders, history, account, analytics), the settings dialog, the symbol search and the hotkey notes now draw their text with Windows' own ClearType renderer. The canvas renderer MetaTrader gives programs only does grey, unhinted smoothing, which is why small Chinese text looked soft; small text is also a little larger.
- **Saving settings is fast again**: on macOS (Wine) a save could take ~10 s on a chart with many workbench drawings; it no longer scans every chart object (≈20 ms).
- Fixed: after a terminal restart the chart could open at the oldest loaded bar instead of the latest one. The chart now follows new bars while the newest bar is in view - also after you drag back to the present, as on TradingView.
- Order panel: text columns no longer touch the number column before them.

## 1.0.6 — 2026-10-15
- **Follow the pointer (hotkeys)**: `Shift+B` / `Shift+S` - a Buy / Sell order follows the mouse (Limit on the favourable side of the price, Stop beyond) and a click on the chart places it with the ticket's size and exits. `Shift+L` / `Shift+P` - the stop loss / take profit follows the mouse; with no draft they act on the newest position or pending order of this symbol and Magic, and the click modifies it. `Shift+E` moves the draft entry. Esc or the same key cancels; nothing is sent before the click.
- **Order type cycle**: `Shift+T` steps through the order types ticked in Settings → Hotkeys (Market / Limit / Stop by default; Stop Limit optional). `Ctrl+Alt+L / P / M` still pick one directly.
- **Price box on order lines**: click it to type a price (Enter applies, Esc cancels); press and drag it to move the line - dragging no longer activates an input box. Live orders go through the same review card as a drag.
- **Hotkeys switch in the toolbar**: 「快捷键 开 / 关」 sits in the toolbar strip next to 「交易面板」; its tooltip lists every binding.
- **Ticket on the left**: the docked ticket opens at the top-left under the toolbar, so the latest bars and the price scale stay visible (drag it anywhere; double-click the header to dock it again).
- **Signal alerts no longer pop up a window**: workbench alerts (patterns, H1/H2/L1/L2) appear as a small note in the chart's top-right corner with the alert sound; license reminders show in the toolbar badge instead of a popup.
- **Settings dialog**: centred on the chart and movable by its title; larger, higher-contrast text.
- Language: switching between Auto / 中文 / English in the settings now takes effect at once.
- One EMA on the chart: the plain MA(20) is removed when the workbench draws its (blue) chart EMA.
- Previous-day high/low lines are off by default (also once for existing settings); turn them on in Settings → General.
- Hotkeys from versions before 1.0.4 that were saved as "none" now get the current defaults once.

## 1.0.5 — 2026-10-15
- **Auto protection (off by default, Settings → Trading)**: auto break-even when a position reaches +0.5R / +1R / +1.5R / +2R (fees included; R = the stop distance at opening, kept across terminal restarts), then optional **ATR trailing** on closed bars (ATR(14) × 1.0-3.0, tighten only). Only positions with this panel's Magic number.
- **Risk caps (off by default)**: max spread per symbol (ticks) and max risk per trade (% of equity). When a cap is exceeded the submit button explains why and nothing is sent. The submit button also shows the trade's risk in money and %.
- **More hotkeys**: set the draft entry / SL / TP at the mouse price (`Shift+E` / `Shift+S` / `Shift+P`) and switch the ticket to limit / stop / market (`Ctrl+Alt+L` / `P` / `M`). Every press shows a short receipt on the chart (done, or why not). Hotkey bindings now apply to every chart of the terminal.
- First start opens a Market **Buy draft** so the ticket is ready to use.
- If MT5's **Algo Trading** is off, the submit button says so (and how to turn it on) instead of failing silently.
- License days are counted on calendar days (UTC) everywhere - the panel, the shop page and the bot show the same number.
- Fixed: settings drop-down lists open next to their field when the page is scrolled.

## 1.0.4 — 2026-10-15
- **Price-action workbench built in**: the TVStudySuite modules (moving averages & patterns, bar count, entry signals) now ship with OrderCanvas on every build, with their settings pages under *Settings → page selector*. The workbench is open source (MPL-2.0); its full source, license and notices are in the package (`TVStudySuite-source`) and in this repository (`TVStudySuite/`).
- **Analytics redesigned** in a strategy-report style: KPI strip, larger equity + drawdown chart with axes and a hover card per trade, and chart cards - profit structure, win / loss donut, P&L distribution, long vs short, by weekday, holding time and close hour - followed by the performance / risk / symbol tables.
- **Hotkeys are typed**: enter `B`, `Shift+S`, `Ctrl+Shift+X`, `F2`... Single letters are allowed. Defaults: Buy `B`, Sell `S`, Close `X`, Break-even `E`, Partial close `H`, Collapse ticket `T`; hotkeys are **off by default** (Panel settings → Hotkeys). Works with Chinese / Japanese / Korean input methods active. A single-letter binding turns off MetaTrader's type-to-switch-symbol box on that chart.
- **Panel settings**: the page selector is a real button next to the title (all builds).
- **License card**: an expired / other-account key keeps showing why it was refused; the toolbar shows the days left as whole days with the end date (a 30-day key shows 30).
- Fixed: after closing the ticket with ×, 「交易面板 / Ticket」 could not reopen it.
- Fixed (macOS): the order panel again reaches the price scale.
- The chart-shift handle (the small triangle at the top of the chart) stays visible with a dark grid.
- License badge moved into the toolbar row (the ticket no longer hides it).
- One version everywhere: EA properties, panel, license card and the indicator show 1.0.4 / 1.04.
- Template follows the author's current chart (zoom, tick volume, right margin, ATR pane height). Installer README: activate in the license card.

## 1.0.3 — 2026-10-15
- **Activate in the chart**: paste the key into the license card and click Activate - no F7 needed. The account number can be selected and copied; the top-right corner shows the days left (or "lifetime").
- **Analytics** is one scrolling page: overview, equity curve, metrics, risk and groups with larger rows.
- **Panel settings** split into General / Trading / Hotkeys; **hotkeys are recorded** - click the field and press the combination (Ctrl+Shift+letter works best).
- Open lists and menus close when you click elsewhere; buttons and rows share one hover highlight.
- Version shown in the panel settings and the license card (EA properties show 1.03).
- Installer: detects portable MetaTrader 5, reports each terminal, writes `install-log.txt`, and explains when the zip was not extracted. Template updated (no volume bars, chart zoom as on the author's chart).
- macOS: the order panel stops at the price scale.

## 1.0.2 — 2026-10-14
- Order panel: **maximise / restore** (header button or double-click); maximised Analytics shows overview, equity curve, metrics, risk and groups on one screen. The ticket steps aside while maximised and otherwise stays above the open panel instead of covering it.
- Hiding the order ticket keeps the order panel and the toolbar; the extra "Order" button is gone (reopen with 「交易面板 / Ticket」).
- 「全部品种 / All symbols」: counts and **close all** now cover every symbol (this panel's Magic only) and ask for a second click to confirm.
- ATR pane is no longer locked: drag its separator, or delete it and it stays deleted on that chart. The template now ships the ATR pane at a quarter height.
- Windows: trading-settings menu no longer clips its text; new input `UiTextSizePercent` (80–125 %); small captions in the order panel are larger.
- Installer: `install.ps1 -Target <folder>` for a portable MT5.

## 1.0.1 — 2026-10-14
- Windows: the panel, toolbar and fonts now keep the same proportions as on a Retina Mac (layout in DPI-independent units) - no more oversized panel on 100 % / 125 % displays.
- Order panel spans the full chart width; when collapsed its header still shows the tabs and balance / equity / floating P&L / free margin.
- The order ticket stops above the order panel header, so the submit button is never covered.
- Crisp vector arrows in the order panel (some Windows fonts lacked the glyphs).

## 1.0.0 — 2026-10
- First release: chart trading ticket (market / limit / stop / stop-limit), draft preview before sending,
  draggable order lines, position-line break-even / partial close / reverse / close, one-click trading,
  staged take-profit, order panel with trade analytics, symbol search, hotkeys, Chinese / English UI.
- Rounded order-line labels, unified fonts, automatic interface font (Windows / Mac), DPI-aware text.
- Offline license keys bound to the MT5 account; free in the Strategy Tester.
