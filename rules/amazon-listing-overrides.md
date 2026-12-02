---
trigger: model_decision
description: "撰写、重写、校验或审查亚马逊（Amazon）Listing 文案、关键词落位、listing-fields.json 与合规标红时必须遵守的用户私有实战标准与手册路径指引。"
---

# 亚马逊 Listing 实战覆写规则

- **手册与脚本直达路径**：执行亚马逊 Listing 文案、侵权合规或验收任务时，直接读取全局 Skill 目录 `~/.gemini/config/skills/amazon-listing-playbook/`（规范与双轨实操提示词在 `references/`，全平台校验脚本 `check_listing.py`、PowerShell 备选 `check-listing.ps1`、建表脚本 `build_workbook.py` 及标红脚本 `write_listing.py` 在 `scripts/`，JSON 样例在 `assets/`），无需跨盘盲搜。
- **第三方品牌前置铁律（零例外）**：正文（标题、亮点、五点、描述）中每次出现第三方品牌名，前面**只能**紧接 `compatible with` 或 `replacement for`（标题首字母大写）。按语义选：本品是适配/配套件用 `compatible with`；本品替换原厂同功能件用 `replacement for`。严禁 `for <Brand>`、`fits <Brand>` 或裸写（描述最末段的标准商标免责句除外）。
- **灵活拆分共现埋词（拒绝死板整词硬塞）**：
  - 对于带第三方品牌的高转化词（如 `<Brand> interlock kit 200 amp`），不要因怕品牌前置而整条放弃；在**同一句内**把品牌规范写在 `compatible with` 之后，并将去掉品牌名后的核心词组（如 `interlock kit 200 amp`、`br interlock kit`）自然融入该句，实现全词根同句共现。
  - 充分利用五点与描述空间补埋高相关无品牌长尾词，尽量让每条五点都有精准关键词命中，并同步将去品牌核心词组与长尾词列入 `listing-fields.json` 的 `keywords[]`，避免覆盖表过稀。
- **五点字符数**：后台上限 500，单条可写 **10–500 字符**（建议 200–400），不必为卡 255 牺牲卖点或埋词（仍须遵守 `Label: ` 后首字母大写、结尾无标点、多句用分号、1–9 英文拼写但测量值留数字、无认证/禁语/不适配品牌）。标题仍严控 ≤75 字符、亮点 ≤125 字符、后台 ST ≤250 字节且不与标题重复。
- **校验脚本调用方式**：优先使用全平台纯 Python 校验脚本，例如 `python "$HOME/.gemini/config/skills/amazon-listing-playbook/scripts/check_listing.py" --path "listing-fields.json" --brand-terms "Eaton" "Cutler Hammer" --forbidden-brands "CH" "Square D"`（零第三方依赖，支持 `--max-bullet 500`）。若使用 Windows PowerShell 版 `check-listing.ps1`，必须用 `-Command` 调用并传数组（切勿用 `-File`，否则会把多个品牌值合并成一个字符串导致品牌检查静默失效）。改完脚本后用一条故意写错的反向样例（如 `for <Brand>`）确认会报 FAIL；`ForbiddenBrands` 中的短大写词（CH、GE、QO）按整词区分大小写匹配，不会误伤 check、each。`write_listing.py` 的五点预算已同步为 500，全部规则须 `0 fail`。
- **事实优先**：配件清单、材质、尺寸一律以用户最新确认的事实为准，写全件数；不写「count the parts」这类暗示缺件的话；同一字段内功能描述不得自相矛盾（如同时写 backfeed kit 与 prevents backfeed）。
- **不写价格与比价**：价格、促销、与竞品或原厂比价（如 $130 vs $19）不进标题/五点/描述/A+；「值不值」用事实表达（如沿用现有配电箱、无需换箱）。
