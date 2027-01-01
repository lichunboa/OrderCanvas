<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/brand/logo-dark-transparent-6x.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/brand/logo-light-transparent-6x.png">
  <img src="assets/brand/logo-light-transparent-6x.png" alt="OrderCanvas — MT5 & MT4 原生可视化下单、拖线算仓与单图历史回放面板" width="320">
</picture>

# OrderCanvas — MT5 & MT4 原生可视化下单、红绿盈亏比拖线算仓与单图历史回放面板

**原生图表可视化下单、多空红绿盈亏比（R:R）拖线自动算手数、半 K 线 `⊕` OHLC 磁吸与单图历史 K 线回放 — 支持 Windows 与 macOS 的 MetaTrader 5（MT5）与 MetaTrader 4（MT4）**  
*纯 MQL 零 DLL · 零 Webhook 桥接延迟 · 含手续费隔夜息真净保本 · 内置 AI 价格行为复盘与免 Key Claude / Cursor / Codex MCP*

[![Release](https://img.shields.io/github/v/release/lichunboa/OrderCanvas?label=release&color=2563eb)](https://github.com/lichunboa/OrderCanvas/releases/latest)
![Platform](https://img.shields.io/badge/MetaTrader-5%20%26%204-1f6feb)
![Engine](https://img.shields.io/badge/图表可视化下单-原生%20MQL-10b981)
![OS](https://img.shields.io/badge/Windows%20%7C%20macOS%20Retina-双端原生支持-475569)
![No DLL](https://img.shields.io/badge/DLL%20%2F%20Webhook-零依赖-2ea44f)
![MCP](https://img.shields.io/badge/AI%20复盘-Claude%20%7C%20Cursor%20%7C%20Codex%20MCP-7c3aed)
[![Workbench](https://img.shields.io/badge/价格行为工作台-MPL--2.0-f97316)](TVStudySuite)

[English](README.md) · **简体中文**

[正式官网](https://getordercanvas.com/oc/shop?lang=zh) · [下载 `v3.0.1` 最新版](https://github.com/lichunboa/OrderCanvas/releases/latest) · [YouTube 完整视频教程](https://youtu.be/ljxu4b76pi4) · [MQL5 市场 (MT5)](https://www.mql5.com/en/market/product/201771) · [MQL5 市场 (MT4)](https://www.mql5.com/en/market/product/207681) · [**图文使用说明书**](docs/USER_GUIDE.zh-CN.md) · [AI 复盘与 MCP](docs/AI_REVIEW_SKILLS.zh-CN.md) · [安装教程](docs/INSTALL.md) · [全部功能](docs/FEATURES.zh-CN.md) · [更新日志](CHANGELOG.zh-CN.md) · [Telegram](https://t.me/OrderCanvasbot)

</div>

![OrderCanvas v3.0.1 — 红绿盈亏比色块 0px 拖线自动算仓、紧凑右上角报单卡与 120ms 紧凑底部实时交易栏](images/3.0.1/01-hero-v301-rr-ticket-dock.png)

> **告别「一边看 TradingView 画图算盈亏比、一边切回 MT5/MT4 按 F9 拿计算器手算手数（或忍受高延迟易掉单的 Webhook 桥接器）」的割裂体验。**  
> **OrderCanvas `v3.0.1`** 将交易员最喜爱的 **可视化红绿盈亏比（R:R）多空头寸色块**、**拖止损线自动换算风险手数（`风险 %` / `固定风险金额`）**、**半 K 线 `⊕` 高低开收定向磁吸**、**分批止盈止损胶囊**、**含手续费+隔夜息真实净保本线**、**单图就地历史 K 线回放（Bar Replay）** 与 **内置 AI 价格行为复盘** 100% 原生搬进你的 **MT5 / MT4** 实盘与模拟图表中 —— **纯原生 MQL 编译、零 DLL、零桥接延迟**。

## 为什么 MT5 / MT4 交易员选择 OrderCanvas？

| 核心场景 / 能力对比 | 原生裸 MT5 / MT4 | TradingView + Webhook 桥接发单 | **OrderCanvas `v3.0.1`（MT5 & MT4 原生内嵌）** |
|---|---|---|---|
| **红绿盈亏比（R:R）可视化色块与拖线自动算仓** | 每次按 F9 弹窗，手按计算器算手数 | 有红绿色块，但**无法读取券商合约规格自动算出 MT5/MT4 手数** | **图上实时绘制红绿盈亏比色块（`0px` 零延迟紧贴）**，拖动止损线实时算出精确手数（`风险 %` / `固定金额` / `净值 %` / `保证金`） |
| **发单链路延迟、报价点差与掉单风险** | 原生直连，但手工改价极慢 | `300–1,500 ms` 跨云端转发，易漏警报、掉单，且 TV 合成报价与券商真实 Bid/Ask 存在点差错位 | **终端原生直连券商撮合（`0 ms` 桥接延迟、`0` 掉单）**，严格对齐当前券商真实买卖价与最小变动价位（Tick Size） |
| **桥接器与分钟级回放额外成本** | `0 USD` | 需分别维护看盘套餐与第三方 Webhook 桥接订阅 | **零桥接月费** · 策略测试器永久免码 · 首月 30 天免费体验 · 支持一次买断（`46.9 USD`） |
| **半 K 线 `⊕` 高低开收定向磁吸** | 无磁吸，手工输价格易出错 | 仅基础弱磁吸 | **止损/止盈胶囊直挂 `⊕` 准星**：靠 K 线**左半侧吸最高/最低价**、**右半侧吸开盘/收盘价**（按 `Shift` 自由落点） |
| **分批止盈止损胶囊与单笔独立追踪护盾** | 需手动右键多次平部分仓位 | 警报脚本配置繁琐 | **从持仓线直接拖出 `25% / 40% / 50% / 75%` 分批胶囊（带右轴实时标尺）** + **`🛡` 单笔保护盾牌**（`ATR` / `EMA20` / `Step-R`） |
| **含手续费 + 隔夜息真实净保本线** | 靠心算，常漏算手续费导致假保本亏钱 | 不知晓券商真实隔夜费与佣金 | **多笔加仓自动合成紫色净保本虚线**（计入双边手续费、隔夜息与滑点缓冲），**点绿色锁形图标一键锁真保本** |
| **分钟级 / Tick 级单图历史 K 线回放** | 自带回测器会重置整套看盘界面 | 分钟/秒级 Bar Replay 需高阶付费套餐 | **当前图表原地历史回放**：`✂` 剪刀选 K 线截断、**9 档倍速**（`1 tick` 至 `5m`）、独立虚拟账户实战演练不碰实盘资金 |
| **多图画线同步（千级对象抗卡顿）** | 多周期图表画线互不连通 | 多图同屏需高阶套餐 | **`O(log N)` 字典序区间跳跃零 IPC 同步（`1,500+` 对象同屏 `< 1 ms`）** + 8 种多周期副图平铺布局，挂高频 EA 亦零卡顿 |
| **实时底部交易栏与真实持仓浮亏（MAE）** | 传统工具箱无 R 倍数与盘中最大浮亏 | 与券商真实账单分离 | **`120ms` 紧凑等宽底部实时交易栏**（消除 7 字符空白，`0px` 分位零抖动，`< 0.5 ms/tick`）、计划 `R` 纪律、毫秒级 **MAE 风险针**、单击直跳成交 K 线 |
| **内置 AI 交易复盘、免 Key MCP 与 `2x` 战报海报** | 手工导 HTML / Excel 贴图问 AI | 需额外购买第三方复盘日志软件 | **底部内置「AI 复盘」**（自动隔离外部 EA 仅归因手操单、**期望值 `E` 四卡** + **7 列分品种统计表**）、**扫码免 Key 直连 Claude / Cursor / Codex MCP 双向回写**、**`2x` 高清曜石隐藏金额海报** |
| **资管考核（Prop Firm）合规与 Mac 高分屏** | 合规，但 Mac 高分屏界面模糊难用 | 第三方云端发单 IP 易触发资管风控 | **100% 纯原生 MQL 编译（`0` DLL）**，`0.97s` 零残留卸载，原生适配 **Windows 与 macOS Wine/CrossOver 4K/5K Retina** |

## `v3.0.1` 核心工作流实机展示

### 1. 红绿盈亏比 `0px` 拖线自动算仓与紧凑右上角报单卡
点击卖价或买价先在图上投射**入场、止损（SL）、止盈（TP）虚线草稿与红绿盈亏比色块** —— **在你按下确认按钮前绝不向券商发出一张误触单**（亦可随时开启顶部「一键交易」瞬时成交）。上下拖动止损线时，红绿阴影以 **`0px` 零延迟紧贴跟随**，手数按你设定的 `风险 %` 或 `固定风险金额` 在 **市价、限价、止损、停损限价** 四种统一生命周期模式下实时自动重算。

![红绿盈亏比拖线自动算手数与四单型统一报单卡](images/3.0.1/mql5-en/01-risk-sizing-drag-stop.gif)

### 2. 半 K 线 `⊕` 定向磁吸、分批止盈胶囊与含成本真实净保本线
每条止损 / 止盈胶囊紧邻 `×` 旁均自带抗锯齿 **`⊕` 磁吸准星**：鼠标贴近 K 线**左半侧自动吸附最高/最低价**，贴近**右半侧自动吸附开盘/收盘价**（按住 `Shift` 任意自由落点）。同方向多笔加仓自动合成**紫色含成本净保本线**（精确计入双边手续费与隔夜息），一键点击绿色锁头锁定 `+0.00` 真净保本，或直接从持仓胶囊拖出最多 3 档 **`25% / 40% / 50% / 75%` 分批平仓胶囊（附右侧价格轴实时标尺）**。

<p align="center">
  <img src="images/3.0.1/02-candle-magnet-staged-be.png" alt="半 K 线 ⊕ OHLC 磁吸、分批止盈胶囊与含成本净保本线" width="49%">
  <img src="images/3.0.1/mql5-en/02-break-even-staged-exits.gif" alt="真实净保本与分批平仓动态闭环" width="49%">
</p>

### 3. `120ms` 紧凑底部实时交易栏（消除 7 字符空白 · `0px` 零跳动 · `< 0.5ms/tick`）
`v3.0.1` 彻底重构底部交易栏顶栏与表格列宽模型：去除旧版 `minInt=6` 的 7 字符多余留白（顶栏「浮动」至 `0.00` 紧凑收拢至 `<= 16px`），采用按真实量级单调自适应的等宽数字槽位 —— 在 4K/5K 高分屏 `120–150 ms` 高频跳价下保持 **`0px` 零抖动** 且 **无需重复上传底部画布位图（`< 0.5 ms/tick`）**。支持统一筛选并手动管理本面板、手机/手操单（`Magic 0`）与外部 EA 订单（自动保本/追踪严格隔离，绝不误动外部 EA）。

![OrderCanvas v3.0.1 紧凑底部实时交易栏实机图](images/3.0.1/03-compact-realtime-dock-v301.png)

### 4. 单图就地历史 K 线回放（`✂` 剪刀选点 · 9 档倍速 · 独立虚拟账户）
无需打开缓慢且破坏图表排版的传统策略测试器：点顶栏「回放」，用 **`✂` 交互式剪刀** 在当前图表任意历史 K 线一键截断，以 **9 档倍速**（`1 tick`、`1 秒`、`1 分钟`、`5 分钟`）步进或连续播放，在**完全隔离的虚拟账户**上练习按风险算仓、分批止盈、真保本与反手 —— 实盘资金零触碰。

<p align="center">
  <img src="images/3.0.1/04-in-chart-bar-replay.png" alt="单图原地历史 K 线回放与剪刀截断" width="49%">
  <img src="images/3.0.1/mql5-en/03-in-chart-replay-virtual-trade.gif" alt="单图历史 K 线回放虚拟下单动态演示" width="49%">
</p>

### 5. 内置「AI 复盘」工作台（期望值 `E` 四卡 + 7 列品种表）、免 Key MCP 与 `2x` 高清曜石海报
底部 **「AI 复盘」** 页签自动剔除外部 EA 成交，仅针对你的**手操交易**输出三段式实战诊断（**做对了什么 / 亏在哪几个动作 / 下个交易日纪律**）；`v3.0.1` 全新升级 **第 4 张 Bento 核心卡片（期望值 `E` 数学公式拆解）** 与 **7 列对齐分品种盈亏拆解表**，单击右侧任意交易记录主图立即跳至对应成交 K 线；支持通过桌面中心扫码**免 API Key 直连本机 Claude / Cursor / Codex（LAN / stdio MCP 双向回写面板）**，或一键导出 **`2x` 高清曜石战报海报（支持「隐藏金额」全文隐私脱敏，仅显 `%` 与 `R` 倍数）** 及 UTF-8 `.md` 复盘报告。

<p align="center">
  <img src="images/3.0.1/analysis.png" alt="OrderCanvas v3.0.1 收益与实际风险（MAE）曲线、期望值 E 与分时段盈亏分析" width="49%">
  <img src="images/3.0.1/05-ai-review-poster-v301.png" alt="OrderCanvas v3.0.1 内置 AI 价格行为复盘与逐笔单击跳 K 线" width="49%">
</p>

<p align="center">
  <img src="images/3.0.1/mql5-en/04-history-locate-analytics-mae.gif" alt="历史战绩定位、实际风险 MAE 曲线与隐藏金额隐私模式动态演示" width="49%">
  <img src="images/3.0.1/mql5-en/06-ai-review-locate-share-poster.gif" alt="AI 价格行为复盘与绩效分析动态演示" width="49%">
</p>

### 6. 开源 `MPL-2.0` 价格行为工作台与 `O(log N)` 零 IPC 多图画线同步
工具栏「模板 -> 价格行为」一键挂载开源 **TVStudySuite**（`MPL-2.0`）：**EMA 20**、跨周期均线、昨日高低收、突破/衰竭缺口、`ii / ioi` 内外包线、**美东 `09:30 ET` 正盘 K 线报数（`B1–B81`）**、**`H1 / H2 / L1 / L2`** 二次入场信号，以及 **`US 23/5` 美盘时段与原生财经日历标记**。支持一键展开 **8 种多周期副图布局**，通过 `v3.0.1` 全新 **`O(log N)` 字典序区间跳跃引擎（`1,500+` `autotrade` 与指标对象同屏单帧 `< 1 ms`）** 实现零卡顿跨图画线同步。

<p align="center">
  <img src="images/3.0.1/06-pa-workbench-multichart.png" alt="MPL-2.0 价格行为工作台与 O(log N) 多图零 IPC 画线同步" width="49%">
  <img src="images/3.0.1/mql5-en/05-pa-studies-templates-workbench.gif" alt="一键价格行为模板、9 组实时预览设置中心与极速快捷键动态演示" width="49%">
</p>

### 7. macOS & Windows 双端统一桌面中心 `v4.8.1`（独立插件热更 & 扫码直连 MCP）
Windows 运行 **`OrderCanvas-Installer.exe`**、macOS 打开 **`OrderCanvas Hub.app`**（`v4.8.1`），自动识别本机全部 MT5 / MT4（含 Mac Wine 与 CrossOver 终端）一键安装、升级或独立干净卸载；支持 **独立插件热更（Plugin-Only OTA）**、三站纯 UTC 会员席位同步与一码直连 Claude / Cursor / Codex MCP。

![OrderCanvas v3.0.1 内置 9 组实时预览 Bento 设置中心与价格行为指标工作台](images/3.0.1/07-desktop-hub-v481.png)

### 8. `v3.0.1` 全功能实机高清动图矩阵（副图画线秒级同步、挂单拖线与收起态浮盈栏、9 组风控设置、22 指标账户看板与桌面中心 `v4.8.1`）

| 同品种主副图画图工具实时双向同步（`M5 <-> H1`） | 挂单拖线预挂、线上有效期与收起态实时浮盈栏 |
|---|---|
| ![多图画图工具零延迟同步](images/3.0.1/mql5-en/07-multichart-drawing-sync.gif) | ![挂单拖线算仓与收起态浮盈栏](images/3.0.1/mql5-en/08-pending-order-drag-and-compact-bar.gif) |
| **34 类原生画图对象**基于 `O(log N)` 零 IPC 区间跳跃引擎双向同步（`< 1 ms`）：在 `M5` 与 `H1` 双图间画通道/矩形/斐波那契/价格签、拖移、变色加粗与删除秒级同步。 | 一键切换 **市价 / 限价 / 止损** 预挂草稿，拖动入场与止损线实时重算 `Risk %` 手数与 `0px` 盈亏比阴影，设置 **`🕒` 挂单有效期**，并支持收起为紧凑实时浮盈顶栏。 |

| 9 分组 Bento 实时预览设置、日亏损熔断锁与 12 语种切换 | 一键 50% 分批平仓、同步反手与 22 指标账户看板 |
|---|---|
| ![9 分组 Bento 设置与风控护栏](images/3.0.1/mql5-en/09-bento-settings-riskguard-i18n.gif) | ![分批平仓、一键反手与 22 指标账户看板](images/3.0.1/mql5-en/10-account-dock-partial-close-reverse.gif) |
| 完整覆盖 **9 大 Bento 设置分组**点击即预览、含手续费隔夜息净保本缓冲、**每日最大亏损 % 熔断锁（Daily Loss Guardrail）**、极速热键与 **12 种界面语言**原地无缝切换。 | 图表持仓胶囊直按 **`50%` 分批平仓**与 **`⇅` 同步反手**（`BUY 0.02 -> SELL 0.02`），底部 **`Account`** 页签实时呈现 **5 大卡片 22 项账户核心指标**与近 30 日已实现净盈亏柱状图。 |

| 半 K 线 `⊕` 定向磁吸、Measured Move 等距投射与多模板切换 | 双端统一桌面中心 `Hub v4.8.1`（独立插件热更 & 扫码 MCP） |
|---|---|
| ![K 线磁吸、Measured Move 与多模板切换](images/3.0.1/mql5-en/11-candle-magnet-measured-move-templates.gif) | ![桌面中心 Hub v4.8.1 控制中心](images/3.0.1/hub-v481-desktop-control-center.gif) |
| 止损胶囊内联 **`⊕` 准星**精准吸附 K 线影线高低点或实体开收价，严格锚定 **AB=CD Measured Move 等距目标、交易区间与高潮通道**，并一键切换 **6 套内置 + 8 套自定义指标模板**。 | **macOS & Windows 桌面中心 `v4.8.1`**：自动探测全机 MT5/MT4 一键注入、**Plugin-Only OTA** 独立插件热更、三站纯 UTC 会员席位管理与局域网扫码直连 **Claude / Cursor / Codex MCP**。 |


## `v3.0.1` + 桌面中心 `v4.8.1` 正式版更新亮点（2027-01-01）

- **多图零 IPC `O(log N)` 区间跳跃画线同步与闲置零 RPC 引擎**：`O(log N)` 字典序前缀跳跃一步跨过 `#`、`autotrade `、`OC_`、`TVST_`、`TVTM_` 等千级对象区间（`1,500+` 对象单帧 `< 1 ms`、`<= 47` 次读取），配合主副图 `SyncMainView()` `O(1)` 零 RPC 缓存与 `15–35s` 闲置错峰（事件响应 `0ms`）。
- **120ms 紧凑底部实时交易栏（消除 7 字符空白，`0px` 零抖动）**：按真实位数单调自适应列宽槽位，顶栏「浮动」至 `0.00` 紧凑收拢至 `<= 16px`，分位跳价 `0px` 零抖动且零整图重传（`< 0.5 ms/tick`），历史账单刷新接入 `O(1)` 脏标记门控。
- **紧凑右上角报单卡、四单型统一生命周期与 `0px` 面板跟手拖拽**：市价/限价/止损/停损限价草稿成交后自动干净归位、`Esc` 一键撤草稿、挂单接管快捷键隔离、面板拖拽 `0px` 同步、全局 `TOAST_CANVAS` 12 语种零截断、首次挂载默认关闭 `ShowATR14` 保持纯净单窗及副图共享宏观日历。
- **AI 复盘期望值 `E` 四卡、7 列品种拆解表与纯 UTC 授权天数**：新增第 4 张期望值 `E` 核心指标卡、7 列对齐分品种绩效表、统一 `0px` 筛选栏、「设置 -> AI 复盘」一键直跑，以及面板/网页/桌面中心三端纯 UTC 自然日历剩余天数 `1:1` 对齐。
- **双端桌面中心 `v4.8.1`**：支持**独立插件热更（Plugin-Only OTA）**、三站真实数据库会员席位 SSOT、Windows 互斥锁异常自愈、`O(1)` 终端拓扑监听与 NTFS `.old.*` 残留自动清扫。完整细节见 [CHANGELOG.zh-CN.md](CHANGELOG.zh-CN.md)。

<details>
<summary><strong>历史版本演进归档（v3.0.0、v2.2.5 – v1.13.0）— 点击展开查看</strong></summary>

- **`v3.0.0`（2026-12-23）**：首发内置 **「AI 复盘」** 工作台（自动隔离外部 EA 手操归因 + 单击直跳 K 线）与 `2x` 高清曜石 **「分享复盘」** 海报（隐藏金额全文脱敏 + `.md` 导出）；上线 macOS & Windows 统一桌面中心 `v4.8.0` 局域网/Stdio MCP 双向桥接（`publish_ai_review`）；`D1/W1/MN1` 大周期 `TVStudySuite` 热路径提速 `93 倍`（`10.1ms -> 69.9μs`）；收敛 9 组 `ⓘ` 设置、8 步新手指引、12 国语言与 `0.97s` 零残留卸载。
- **`v2.2.5`（2026-12-19）**：分批止盈/止损胶囊（`25% / 40% / 50% / 75%` + 右轴实时标尺）、半 K 线 `⊕` 左右定向磁吸、毫秒级 Tick 在途手数 **MAE** 与资金曲线风险针、一键隐藏金额模式与图内 `2x` 高清战报卡。
- **`v2.2.4`（2026-12-14）**：`CHART_END` 绝对锚定 + `TVSafeNavigateKeepNearBar` 事后回读自愈根除 10 万根满缓冲跳回历史起点问题，新增订单线「简洁模式」与 Mac 4K Retina 多单渲染加速。
- **`v2.1.9`（2026-12-07）**：止损/止盈胶囊直挂 `⊕` 轻磁准星、适配美盘 `23/5` 连续交易制并锁定 `09:30 ET` 正盘 `B1–B81` 报数、Mac Retina `< 600ms` 冷启动与 MT4 专属模板 `OrderCanvas-MT4.tpl`。
- **`v2.1.8`（2026-12-02）**：曜石纯粹单卡改单、持仓线 `🛡` 单笔保护盾牌（`全局规则 | 本单独立`）、1:1 收起态面板对称、`< 400ms` 极速切周期与 `< 10ms` `B / S` 快捷键秒出线。
- **`v1.16.0 – v1.18.1`**：MT5（`.ex5`）与 MT4（`.ex4`）双平台同包交付并共享 2 个授权席位，新增收盘 EMA / Step-R 阶梯追踪、计划 `R` 纪律标签与挂单线 `🕒` 有效期设置。
- **`v1.13.0 – v1.15.3`**：单图原生历史 K 线回放与独立虚拟账本、双列 Bento 设置中心点击即实时预览、三态灰色虚线参考止盈止损与多仓位合并净保本成本线。
- 完整逐版本更新记录请查阅 [**CHANGELOG.zh-CN.md**](CHANGELOG.zh-CN.md)。

</details>

## 60 秒三步快速上手

1. **下载双端桌面中心 `v4.8.1`**（[GitHub Releases](https://github.com/lichunboa/OrderCanvas/releases/latest) 或 [正式官网](https://getordercanvas.com/oc/shop?lang=zh)）：Windows 双击 **`OrderCanvas-Installer.exe`**，macOS 打开 **`OrderCanvas Hub.app`**，自动扫描本机全部 MT5 / MT4 一键装入（亦支持解压 `OrderCanvas-3.0.1.zip` 运行 `Install.bat` / `bash Install-Mac.command`）。
2. 在 MT5 或 MT4「导航器」右键刷新，把 **OrderCanvas** 拖入图表并保持顶栏 **「算法交易 / 自动交易」** 开启 —— 默认完全保留你原有的图表配色，随时可在面板顶栏「模板」一键套用价格行为套件。
3. **零门槛免费体验**：在 **策略测试器（Strategy Tester）中免授权码**即可无限体验全部核心功能；实盘或模拟图表在「工具 → 选项 → EA 交易」勾选允许 WebRequest 并添加 `https://getordercanvas.com`，点一下即可免密开启 **首月 30 天完整版免费体验**（含 2 个 MT5/MT4 共享席位）。

## 开源模块与商业产品架构

| 仓库路径 | 许可证 | 模块定位与开放内容 |
|---|---|---|
| [`OpenUtilities/`](OpenUtilities/) | **MIT** | 独立可复用的 MQL5 基础工具库：按止损距离风险算手数、K 线倒计时、有效期日历计算、胶囊防重叠排布与高分屏/滚轮几何算法 |
| [`TVStudySuite/`](TVStudySuite/) | **MPL-2.0** | **价格行为指标工作台**完整开源源码（`EMA20`、跨周期均线、缺口、`ii/ioi`、昨日高低收、美盘 RTH `B1–B81` K 线报数、`H1/H2/L1/L2` 二次入场信号），同时随每个发行包完整附带 |
| **OrderCanvas 交易面板（`OrderCanvas.ex5` / `.ex4`）** | **商业闭源** | 可视化报单卡、红绿 R:R 拖线执行引擎、分批平仓保护、单图历史回放虚拟撮合、AI 复盘交互与双端桌面中心（详见[开源范围与商业许可说明](docs/OPEN_SOURCE.zh-CN.md)） |

文档导航与社区共建：
- **交易员文档**：[图文使用说明书](docs/USER_GUIDE.zh-CN.md) · [全部功能清单](docs/FEATURES.zh-CN.md) · [Windows / macOS 安装指南](docs/INSTALL.md) · [AI 复盘与 MCP 接入指南](docs/AI_REVIEW_SKILLS.zh-CN.md)
- **开发者与反馈**：[开发者入门](docs/DEVELOPERS.zh-CN.md) · [仓库结构说明](docs/PROJECT_STRUCTURE.md) · [贡献指南](CONTRIBUTING.md) · [Issues 问题反馈](https://github.com/lichunboa/OrderCanvas/issues) · [安全报告](SECURITY.md)

## 授权与价格（MT5 & MT4 共享席位）

| 方案 | 价格（USD） | 席位与权益说明 |
|---|---|---|
| **策略测试器评估** | **0 USD** | MT5 / MT4 策略测试器可视化回测免授权码无限使用 |
| **首月免费体验** | **0 USD · 30 天** | 实盘与模拟图表联网免密一键激活完整功能（2 个 MT5 & MT4 共享席位） |
| **月付** | **2.9 USD / 月** | 2 个 MT5 & MT4 共享交易账户席位，支持自助换绑 |
| **季付 / 半年付** | **7.9 USD / 14.9 USD** | 2 个 MT5 & MT4 共享交易账户席位，含持续更新 |
| **年付** | **29 USD / 年** | 2 个 MT5 & MT4 共享交易账户席位，含持续更新 |
| **永久买断** | **46.9 USD（一次付清）** | 2 个 MT5 & MT4 永久共享席位，含后续 `v3.x+` 版本升级 |

商业授权与自助秒级换绑可在 [正式官网](https://getordercanvas.com/oc/shop?lang=zh) 或 Telegram [@OrderCanvasbot](https://t.me/OrderCanvasbot) 办理（支持微信支付、Apple Pay、PayPal、银行卡及低手续费 `BSC / Arbitrum / Polygon / TRC20` 多链 USDT，首购享 14 天全额退款保障）。亦可在 [MQL5 官方市场 (MT5)](https://www.mql5.com/en/market/product/201771) 与 [MQL5 官方市场 (MT4)](https://www.mql5.com/en/market/product/207681) 获取零网络纯净版。

## 常见问题（FAQ）

**参加 FTMO、FundedNext、The5ers 等资管考核（Prop Firm）安全合规吗？**  
完全合规。OrderCanvas 是 **100% 纯原生 MQL5 / MQL4 编译的手工辅助面板**，**不含任何 DLL**，也不经过任何第三方云端跟单桥接 IP 发单；每一笔交易均由你本机 MetaTrader 终端直连券商发出，且自动保本/追踪严格隔离绝不触碰外部 EA 订单。

**macOS（Apple Silicon M1/M2/M3/M4 + 4K/5K Retina 显示器）能流畅运行吗？**  
能，且作为一等公民深度优化。无论是 MetaQuotes 官方 macOS Wine 版还是 CrossOver 瓶子，直接打开 `OrderCanvas Hub.app v4.8.1` 即可一键装入，自动匹配苹方高清字体、闲置零重绘与 `0-RPC` 丝滑拖拽。

**对冲（Hedging）还是净额（Netting）账户？黄金（`XAUUSD`）、外汇、股指、加密货币都支持吗？**  
全部支持。面板直接从当前券商读取品种真实合约乘数、最小跳动点值（Tick Size / Tick Value）、手续费与保证金比例，净额账户部分平仓自动采用反向成交实现。

**它会自动发信号或替我全自动开仓吗？**  
不会。OrderCanvas 是专为自主交易员打造的可视化算仓执行、风控管理、单图回放与 AI 复盘工作台：不产生喊单信号、不自动开仓，所有可选保护规则（自动保本、追踪止损、分批止盈）仅在你主动开启后管理你的仓位。

## 风险提示

保证金交易外汇、贵金属、股指与差价合约具有较高风险，未必适合所有投资者。OrderCanvas 是图表交易执行与复盘辅助工具，不提供任何交易信号或投资建议，请务必先在模拟账户中充分熟悉各项功能。

OrderCanvas 是独立研发的软件产品，与 MetaQuotes Ltd. 或 TradingView, Inc. 不存在任何隶属、赞助或背书关系；文中提及之 "TradingView" 与 "MetaTrader" 均为其各自权利人商标，仅用于说明交互范式兼容性与运行平台支持。

© 2026–2027 OrderCanvas. 保留所有权利，详见 [LICENSE](LICENSE)。`TVStudySuite` 价格行为工作台按 MPL-2.0 独立开源（[`TVStudySuite/`](TVStudySuite)），`OpenUtilities` 按 MIT 独立开源（[`OpenUtilities/`](OpenUtilities)）。
