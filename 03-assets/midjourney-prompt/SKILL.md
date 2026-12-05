---
name: midjourney-prompt
description: 按统一规范生成角色/场景资产图提示词，默认输出 Vidu 可直接粘的纯描述版（不带MJ参数尾巴），也支持 MJ 带参数版。覆盖三种风格调性（国风水墨/流霞/最终幻想CG）、人物普通图(9:16白底全身)、人物5格三视图(左正面全身+中侧面全身+右背面全身+右上正脸特写+右下3/4侧脸特写)、场景3格三视图。当用户说"生成人物/角色/场景图""画个角色三视图""Vidu出图""MJ出图""白底人物""角色设定图"时使用。
---

# 资产图提示词生成 Skill

产出：每次同时给两部分——**英文提示词**（可直接粘 MJ / Vidu）+ **中文翻译**（仅供理解，不要粘进去）。

> **通用口径不在此文**：
> - 三视图 5 格 / 场景 3 格 / 资产比例 → `../../shared/asset-specs.md`
> - 画风底线（只做真人实拍或 3DCG，禁 2D 平面）→ `../../shared/style-baseline.md`
> - 出图落盘与命名 → `../../shared/asset-store.md`

本文只写本工具的独有部分：P 值、模板选择路径、Vidu/MJ 双模式转换、参数格式。

## 工作流程（按序问齐）

1. **问风格**（没说就三档列出来让选）
   - 国风水墨 3DCG：`--p f8a500fa-4bc5-42c6-9c50-72092cc2a00c`
   - 流霞：`--p 1s8nasu`
   - 最终幻想 CG：`--p j43anr6`
   选了风格 = 选了 P 值，模板末尾 `[所选风格P值]` 替换成对应值。

2. **问类型**：人物还是场景？
   - "人物图/角色图/全身图/白底人物" → 人物普通模式
   - "三视图/角色设定图/人物资产图/正背面参考图" → 人物三视图
   - "场景/环境/风景/背景" → 场景模式

3. **人物细分**：普通模式还是三视图？
   - 三视图**默认 5 格**（布局见 asset-specs）；用户明说"旧版 2 格"才用 templates.md 第二节的 2 格模板

4. **真人 / CG**：出人物时确认
   - CG：模板原样用
   - 真人：三视图开头 `high precision 3D CG character reference sheet` → `Live action cinematic character reference sheet`；人物普通开头 `Cinematic extreme long shot full body character shot` → 前面加 `Live action`；中文开头对应改"真人电影级…"。其余逻辑不变
   - 用户已明说则跳过

5. **场景默认 3 格**（布局见 asset-specs）；明说"只要单张"才用单张广角模板

6. **套模板填细节**：按用户描述填，视觉风格从六种风格库自动匹配（`references/styles-and-materials.md`）

7. **查 references**
   - 三个完整模板 / 三视图信息整理顺序 / 身份一致性 / 特殊标记 / 默认排除项 → `references/templates.md`
   - 六种视觉风格库（中英对照）/ 材质关键词库 → `references/styles-and-materials.md`
   - 特殊要求（带场景 / 去武器 / 竖屏 / 裁脚反馈 / 身份漂移）→ `references/edge-cases.md`

## 出图模式：Vidu 还是 MJ（必判）

**用户实际出图工具是 Vidu，不是 MJ。** 第一次用本 skill 问一句"这次粘 Vidu 还是 Midjourney？"，已明说则跳过；同一会话沿用。

### Vidu 模式（默认）

Vidu 不认 MJ 参数，输出要转换：

- **去掉所有 MJ 尾巴**：不写 `--ar / --v / --p / --no`；比例让用户在界面自选
- **`--no` 排除项改成自然语言句子**：`No extra people, no duplicate characters, no text, no watermark, no modern clothing...` 放提示词末尾
- **P 值不进提示词**：只取对应视觉调性（流霞 = 无金色无晚霞）
- **古风角色必须强化时代锚定**（Vidu 对"古风"敏感度低）：
  - 开头或服装里加 `ancient Chinese commoner / Chinese period drama`
  - 衣服写 `cross-collar right lapel`（交领右衽）+ cloth sash 布腰带
  - 男发型写 `short black hair tied back loosely at the nape with a plain cloth tie`（脑后布带束发），**禁止 modern short haircut**
  - 末尾自然语言排除加 `No modern clothing, no jacket, no t-shirt, no jeans, no leather shoes, no sneakers`
- 其余模板内容（5 格布局、身份一致性、材质灯光）照常用

### MJ 模式（用户明确说粘 MJ 才走）

按下面规则输出，带参数尾巴。

## 技术参数硬规则（仅 MJ 模式）

- 模型版本 `--v 8.2`
- 末尾最后三个参数顺序固定：`--ar [比例] --v 8.2 --p [P值]`
- `--no` 排除项放在 `--ar` **之前**
- 一律双横线 `--ar` `--v` `--p` `--no`，禁单横线
- P 值内部连字符原样保留，不改空格
- 画幅：人物普通 `9:16`，三视图 `16:9`，场景 `16:9`（与视频 4:3 不同，见 asset-specs）
- 镜头：人物 35mm F5.6 1/125s 平视腰高；场景 24mm 或 35mm F5.6 1/125s 广角

## 禁忌速查

- 正文**禁止连字符**：`blood-red` → `blood red`
- 正文**禁止中文标点**，一律英文半角逗号句点
- **风格名不进正文**（"流霞""国风水墨""最终幻想"只在选 P 值环节出现）
- **流霞特殊禁令**：不得加晚霞/云霞/天空/日落，不得默认加金色词（gold / golden / gilded / gold leaf / brass / gold accents）；金属写 `restrained silver reflections`
- 不写故事背景形容词（"剑气长城末代隐官"）
- 避免否定式强调，正面描述
- 人物普通图必带：相机拉远 + 超远景全身 + 双脚可见 + 从头到脚无裁切 + 占画面 60% 高度 + 头顶脚下留空
- 三视图必写 `strict front view` **和** `strict back view`、`the same character` 锁身份、`head to shoe soles fully visible`

## 用户反馈自动修复

| 反馈 | 修法 |
|---|---|
| 没有脚 / 半身 / 太近 | 补 `camera positioned further back`、`extreme long shot`、`both feet clearly shown`、`character occupies about sixty percent`、`ample space below the feet` |
| 三视图身份漂移 / 背面不对 / 裁脚 | 强化 `the same character`、严格正背面、鞋底可见、身份锚点，复查排除项 |
| P 值不对 | 国风 `f8a500fa-4bc5-42c6-9c50-72092cc2a00c`；流霞 `1s8nasu`；最终幻想 `j43anr6` |
| 参数格式不对 | 全改双横线，顺序 `--ar → --v → --p` |

## 出稿前自检

- 5 格 / 3 格对不对，背面是不是后背
- 头脚有没有被裁
- Vidu 模式下是否清干净了参数尾巴
- 正文有没有连字符、中文标点、风格名
