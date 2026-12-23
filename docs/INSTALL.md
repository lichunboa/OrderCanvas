# 安装与激活 · Install & Activate (`v3.0.0` / Desktop Hub `v4.8.0`)

> 完整图文功能导览请参阅 **[使用说明书（USER_GUIDE.zh-CN.md）](USER_GUIDE.zh-CN.md)** · **[User Guide (USER_GUIDE.md)](USER_GUIDE.md)** · **[AI 复盘与 MCP 接入指南（AI_REVIEW_SKILLS.zh-CN.md）](AI_REVIEW_SKILLS.zh-CN.md)**。

## 1. 获取桌面中心与授权

你可以通过 **正式官网 [getordercanvas.com](https://getordercanvas.com/oc/shop?lang=zh)**、**GitHub Releases** 或 **Telegram 机器人 [@OrderCanvasbot](https://t.me/OrderCanvasbot)** 获取安装包与授权：

1. **新用户首月 30 天完整版免费体验**：在官网免密登录（支持邮箱、纯数字 QQ 号自动补全 `@qq.com` 6 位验证码、Google 或 Telegram 一键登录），无需预填卡密即可直接下载双端桌面中心并绑定 **MT5 / MT4 交易账户号码**（纯数字，可在终端左上角标题栏或「导航器 → 账户」查看，支持自定义账户备注）；
2. **透明商业授权方案（MT5 & MT4 双端通用 · 含 2 个共享席位）**：
   - 首月体验：`0 USD`（30 天完整功能，含图表回放、AI 复盘与双端桌面中心）
   - 月付：`2.9 USD / 月`（季付 `7.9 USD` · 半年付 `14.9 USD`）
   - 年付：`29 USD / 年`
   - 永久买断：`46.9 USD`（一次付清，含后续版本更新）
3. **支付与换绑**：支持在线快捷收银台（微信支付 / Apple Pay / Google Pay / PayPal / 国际银行卡）及多链低手续费数字货币转账（`BSC BEP20 / Arbitrum / Polygon / TRC20`），首购享 14 天全额退款保障；换电脑、挂云服务器（VPS）或更换交易账号可随时在官网「个人中心」或桌面中心自助换绑。

## 2. 安装（Windows & macOS 统一桌面中心）

**Windows（`OrderCanvas-Installer.exe` 图形化桌面中心）**
1. 下载并双击运行单文件 **`OrderCanvas-Installer.exe`**；
2. 桌面中心自动扫描本机全部 MT5、MT4 与 `/portable` 便携版终端（正在运行的终端高亮标识，支持一键**全选 / 取消全选**、一键升级或逐项干净卸载；未列出的便携目录可点 **添加文件夹…** 手动指定）；
3. 点击 **一键安装**（自动写入 `OrderCanvas.ex5` / `OrderCanvas.ex4` 与推荐模板并校验 SHA-256 摘要），在 MT5 / MT4 导航器右键「刷新」（或重启终端）后将 `OrderCanvas` 拖入图表。

- 若出现「Windows 已保护你的电脑」：点击 **更多信息 → 仍要运行**；
- 桌面中心仅复制已签名的面板组件与模板文件，不注入任何 DLL、不修改终端全局配置、不读取交易密码；
- 若需手动离线脚本安装，也可解压 `OrderCanvas.zip` 运行 `Install.bat`。

**macOS（`OrderCanvas Hub.app` 原生图形化桌面中心 · Wine / CrossOver 4K 优化）**
1. 下载 `OrderCanvas-Hub-macOS.zip`，双击解压出单个 **`OrderCanvas Hub.app`**（可拖入 `/Applications` 应用程序目录）；
2. 打开 **`OrderCanvas Hub.app`**，自动识别 MetaTrader 5 / 4 for Mac、券商定制版及 CrossOver 容器，点击 **一键安装** 即可完成部署（无需敲终端命令；若首次打开遇 macOS 安全提示，前往「系统设置 → 隐私与安全性」点击「仍要打开」即可）；
3. 在 MT5 / MT4 导航器右键「刷新」（或重启终端），将 `OrderCanvas` 拖入图表。

**手动复制文件（任何电脑 / 云服务器备选）**
1. 在 MT5 / MT4 顶部菜单点击 **文件 → 打开数据文件夹**；
2. **MT5**：将 `OrderCanvas.ex5` 复制到 `MQL5/Experts`，`OrderCanvas.tpl` 复制到 `MQL5/Profiles/Templates`；
   **MT4**：将 `OrderCanvas.ex4` 复制到 `MQL4/Experts`，`OrderCanvas-MT4.tpl`（或 `OrderCanvas.tpl`）复制到 `templates`；
3. 重启终端或在导航器右键刷新。

## 3. 加载、激活与 8 步新手指引

1. 将 `OrderCanvas` 从「导航器 → EA 交易」拖入图表，勾选 **允许算法交易**，并确认终端顶部工具栏「算法交易 / 自动交易」处于绿色开启状态（`v3.0.0` 首次加载默认将最新 K 线置于左侧 `50%` 舒适留白位置，释放右侧纵轴自由平移空间）；
2. 激活方式（二选一，另外在**策略测试器**中无需授权码即可直接测试全部核心功能）：
   - **联网免密激活（推荐）**：在 MT5 / MT4 `工具 → 选项 → EA 交易` 勾选「允许 WebRequest 用于所列 URL」并添加 `https://getordercanvas.com`（可在桌面中心或授权卡一键复制），已绑定账号拖上图表即自动激活；
   - **备用离线激活码**：在无外网或防火墙隔离环境下，将个人中心生成的 `OC1-...` 备用离线码粘贴进图表授权卡片点击 **激活**（或按 `F7 → 输入参数 → LicenseKey` 填入）。
3. 首次激活后可跟随内置 **8 步交互新手指引** 快速体验拖线算仓、含佣保本、图表回放与第 8 步 AI 复盘及 2x 战报分享；核心面板、工具栏与设置项支持 **12 种界面语言**（提供完整中/英双语实战诊断文案），可在「设置 → 界面与图表」即时切换。
4. **干净卸载**：从图表移除 `OrderCanvas`（或在桌面中心点击卸载）时，面板会在约 `0.97s` 内完成零残留清理，不在图表上遗留任何画布、副窗或辅助线条。

## 4. 连接 AI 复盘（LAN MCP 免 Key 直连 / 自配模型）

在图表工具栏打开 **设置 → AI 复盘**（第 9 组设置，每项均配 `ⓘ` 悬停说明）：
- **方式 A · 桌面中心局域网 MCP 双向直连（推荐 · 免 API Key）**：打开 `OrderCanvas Hub` 扫码或复制本机 MCP 配置，即可免第三方 API 计费直连本机 **Claude Desktop / Cursor / Codex**，AI 助手读取手操日志（自动隔离其他 EA 订单）后可通过 `publish_ai_review` 直接把三段式诊断与逐笔点评回写至 MT5 / MT4 面板；
- **方式 B · 自主配置模型与标准模板**：在设置页填入自有 DeepSeek / OpenAI / Gemini 或兼容 API 接口，支持一键 **导出 / 导入标准价格行为复盘模板（`.md`）**；
- **方式 C · 价格行为每日排程分析同步**（授权版绑定会员账号后可选开启）。

## 5. 经济事件与常见问题排查

- **经济事件无需 WebRequest**：图表底部财经日历直接读取终端内置日历（默认显示高 + 中等影响事件）；仅在需要额外拉取央行/统计局官方发布标题时才按提示按需放行对应官方域名（如 `https://apps.bea.gov`）。
- **诊断与排障**：如遇异常，可在「设置 → 账户 → 发送诊断」一键上传脱敏性能摘要（不含密码、持仓或账户敏感隐私），或在数据文件夹查看 `MQL5/Files/OrderCanvas/diagnostics.log`。

---

## English (`v3.0.0` / Desktop Hub `v4.8.0`)

> For full visual walkthroughs see **[User Guide (USER_GUIDE.md)](USER_GUIDE.md)** and **[AI Review & MCP Setup (AI_REVIEW_SKILLS.md)](AI_REVIEW_SKILLS.md)**.

### 1. Get the Desktop Hub & License

1. **First Month Free (30-Day Full Online Trial)**: Sign in at **[getordercanvas.com](https://getordercanvas.com/oc/shop?lang=en)** (Email 6-digit code, Google, or Telegram) or message **[@OrderCanvasbot](https://t.me/OrderCanvasbot)** to download the unified Desktop Hub and bind your numeric **MT5 / MT4 account number**—no license key copy-pasting required.
2. **Transparent Plans (Shared Across MT5 & MT4 · 2 Trading Account Seats)**:
   - First-Month Free Trial: `0 USD` (30 days, full features including Bar Replay, AI Review & Desktop Hub)
   - Monthly: `2.9 USD / mo` (Quarterly `7.9 USD` · Semi-Annual `14.9 USD`)
   - Yearly: `29 USD / yr`
   - Lifetime: `46.9 USD` (one-time payment, includes future updates)
   - Checkout supports Card, Apple Pay, Google Pay, PayPal, WeChat Pay, and low-fee multi-chain USDT (`BSC / Arbitrum / Polygon / TRC20`), backed by a 14-day refund guarantee and self-service seat rebinding across Windows, macOS, and VPS.

### 2. Install (Unified Windows & macOS Desktop Hub)

- **Windows (`OrderCanvas-Installer.exe`)**: Run the single-file installer to auto-detect all local and `/portable` MT5 & MT4 terminals, select your targets (Select All / Clear All supported), and click **Install** (deploys SHA-256 verified `OrderCanvas.ex5` / `OrderCanvas.ex4` and templates; per-terminal clean uninstall included).
- **macOS (`OrderCanvas Hub.app`)**: Extract `OrderCanvas-Hub-macOS.zip`, open **`OrderCanvas Hub.app`**, auto-detect macOS MT5 / MT4 / CrossOver bottles (optimized for 4K Retina Wine rendering), and click **Install**—no Terminal commands required.
- **Manual Data Folder Copy (Optional)**: Copy `OrderCanvas.ex5` to `MQL5/Experts` (`OrderCanvas.tpl` to `MQL5/Profiles/Templates`) or `OrderCanvas.ex4` to `MQL4/Experts` (`OrderCanvas-MT4.tpl` to `templates`), then refresh Navigator.

### 3. Activate, 8-Step Tour & Clean `0.97s` Unload

1. Drag **OrderCanvas** from Navigator onto any chart and enable **Algo Trading / AutoTrading** (on attach, `v3.0.0` defaults to a comfortable leftmost `50%` chart shift so right-side vertical Y-axis panning stays unobstructed). Every feature also runs in the **Strategy Tester without a license**.
2. **Online Activation (Recommended)**: In `Tools → Options → Expert Advisors`, allow WebRequest to `https://getordercanvas.com`; bound accounts activate automatically on chart attach. Offline fallback `OC1-...` keys remain supported for air-gapped terminals.
3. Follow the interactive **8-step onboarding guide** and switch freely across **12 UI languages across core panel, toolbar, and settings controls (with full English & Chinese tactical prose)** under `Settings → Interface`. Removing OrderCanvas from a chart completes a **zero-residual clean unload in `~0.97s`** with no leftover objects.

### 4. Connect AI Review (Keyless LAN MCP or BYO Model)

Open **Settings → AI Review** (the 9th settings group, complete with hover `ⓘ` guides):
- **Keyless LAN MCP (Recommended)**: Scan the QR or copy the local MCP config in `OrderCanvas Hub` to connect **Claude Desktop, Cursor, or Codex** with zero API key billing; `publish_ai_review` writes 3-part diagnoses and per-trade reviews (manual trades isolated from EAs) straight back into the MT5/MT4 panel.
- **BYO Model & Canonical Template**: Configure DeepSeek, OpenAI, Gemini, or any OpenAI-compatible endpoint and export/import the canonical `.md` price-action review template (`price_action_core.md`).
