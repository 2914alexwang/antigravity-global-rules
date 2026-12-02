# Antigravity Global Rules（跨设备全局规则包）

一套开箱即用、已脱敏的 **Antigravity 全局规则集**（共 **8 条**：6 条常驻 `always_on` + 2 条按场景触发 `model_decision`），支持多台电脑一键安装与后续同步更新。

---

## 一键安装 / 同步更新

> 重复执行下方命令即可随时将本机规则同步到 GitHub 最新版；脚本会自动把已有同名旧规则备份到 `backup_时间戳` 目录，防止误覆盖。

### 1. Windows（PowerShell 一行搞定）
```powershell
irm https://raw.githubusercontent.com/2914alexwang/antigravity-global-rules/main/install.ps1 | iex
```

### 2. macOS / Linux（终端一行搞定）
```bash
curl -fsSL https://raw.githubusercontent.com/2914alexwang/antigravity-global-rules/main/install.sh | bash
```

### 3. 直接发给新电脑的 Antigravity 帮你装
在新电脑打开 Antigravity，直接粘贴这句话：
```text
请帮我从 https://github.com/2914alexwang/antigravity-global-rules 安装并同步全部全局规则到本机的 ~/.gemini/config/rules/ 目录。
```

### 4. Git 克隆方式（便于双向修改与推送更新）
```bash
git clone https://github.com/2914alexwang/antigravity-global-rules.git
cd antigravity-global-rules
# Windows:
powershell -ExecutionPolicy Bypass -File .\install.ps1
# macOS / Linux:
bash ./install.sh
```

安装完成后，**新开一个 Antigravity 对话**即可全部自动生效。

---

## 规则清单（共 8 条）

| 文件 | 触发方式 | 核心作用 |
| :--- | :--- | :--- |
| `rules/chinese-language.md` | `always_on` | 全程简体中文、自动设中文标题、操作前说明用途/风险/所需操作 |
| `rules/review-mode-advisor.md` | `always_on` | 风险分级推荐审查模式、高危“先停后动”硬刹车、弹窗 `1/2/3` 精准建议 |
| `rules/anti-sycophancy-strict-qa.md` | `always_on` | 反迎合「有错推定 + 先查后判」严苛质检与三段式验收输出 |
| `rules/self-verify-before-asking.md` | `always_on` | 先自查历史与本地资产再开口、禁止反复确认、默认最高置信度先落地 |
| `rules/image-generation-quota.md` | `always_on` | 严控 AI 出图数量、禁止后台自动多轮重绘、微调优先本地脚本 |
| `rules/idea-vault.md` | `always_on` | 灵感快捕、进度闭环流转与已落地资产防遗忘提醒 |
| `rules/amazon-listing-overrides.md` | `model_decision` | 亚马逊 Listing 实战覆写铁律、五点规范与 Python 校验脚本指引 |
| `rules/local-product-assets-first.md` | `model_decision` | 本地实拍/抠图素材优先、电商 5 维实战审图与图片版本号留存 |

---

## 配套 Skill 联动（按需安装）

- **亚马逊 Listing 全流程 Skill**：
  ```bash
  git clone https://github.com/2914alexwang/amazon-listing-playbook.git ~/.gemini/config/skills/amazon-listing-playbook
  ```
- **Idea Vault 灵感库**：如需跨设备同步灵感记录，一并同步 `~/.gemini/idea-vault/` 与 `~/.gemini/config/skills/idea-vault/`。
- **本地产品素材目录**：导入后可按当前电脑的实拍素材盘路径，微调 `~/.gemini/config/rules/local-product-assets-first.md`。
