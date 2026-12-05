# 特殊要求处理与高频禁忌

## 目录
- [一、特殊要求处理表](#一特殊要求处理表)
- [二、高频禁忌清单](#二高频禁忌清单)
- [三、交付前静默检查](#三交付前静默检查)

---

## 一、特殊要求处理表

| 用户要求 | 处理方式 |
|---|---|
| 人物图带场景 | 人物放进场景，画幅按用户要求，默认 16:9 |
| 人物图去武器 | 删所有武器描述，不刻意强调 |
| 人物图加武器 | 人物描述后加武器细节 |
| 场景图竖屏 | `--ar 16:9` 改 `--ar 9:16` |
| 调整光效 | 在模板基础上改主光/补光/轮廓光描述 |
| 调整背景 | 把纯白背景改成指定背景 |
| 调整画幅 | 直接改 `--ar` |
| 减少某元素数量 | `countless` 改 `a few` 或 `some`，不刻意强调 |
| 增加某元素数量 | `a few` 改 `countless` 或 `thousands of` |
| 人物没脚 | 加 `camera positioned further back`、`extreme long shot`、`both feet clearly shown within the frame`、`ample space below the feet` |
| 人物不是全身 | 加 `entire body from head to toe fully visible`、`full body character shot` |
| 人物太近 | 加 `character occupies about sixty percent of the frame height`、`camera positioned further back` |
| 镜头太紧 | 加 `extreme long shot`、`vertical composition`、`ample space above the head` |
| 不要裸露皮肤 | `no exposed hands`、`no exposed neck` |
| 头发飘出头盔 | 改短发，或加 `hair fully contained inside the helmet`、`no hair floating out` |
| 三视图改画幅 | 默认 16:9，用户明确要求才改 `--ar`，保留 `--v 8.2 --p [P值]` |
| 三视图带武器 | 配件区加武器，排除项删 `weapons` |
| 三视图不要武器 | 保留 `weapons, props, handheld objects` 排除项，正文不写武器 |
| 三视图要特殊字母标记 | 写几何标记如 `a clean geometric L shaped insignia integrated into the jewelry and tattoo`；排除项保留 `random typography, captions, logo`，不要用宽泛 `--no text` |
| 流霞风格出坐骑 | 按场景/人物资产逻辑处理，P值用 1s8nasu，其余模板不变，不自动加金色 |
| 最终幻想风格出人物 | 按人物普通/三视图模板，P值用 j43anr6，其余不变 |

---

## 二、高频禁忌清单

| 禁忌项 | 正确做法 |
|---|---|
| 连字符 | `orange teal` 而非 `orange-teal`；`hyper realistic` 而非 `hyper-realistic` |
| 参数单横线 | 必须 `--ar` `--v` `--p` `--no`，不写 `-ar` `-v` |
| 中文标点 | 用英文逗号和句点 |
| 参数顺序错 | 必须 `--ar` → `--v` → `--p` |
| 参数写中间 | 参数只在末尾 |
| 否定式强调 | 正文正面描述，不写"没有XX" |
| 冗余强调 | 不写"不要扛在肩上"这类 |
| 故事背景形容词 | 不写"剑气长城末代隐官"这类设定 |
| 人物裁脚 | 必带双脚可见、相机拉远、超远景全身 |
| 人物半身 | 必带从头到脚完整可见、无裁切 |
| 人物太近 | 必带人物占画面60%、相机拉远 |
| 三视图只有正面 | 必须同时写 `strict front view` 和 `strict back view` |
| 三视图身份漂移 | 用 `the same character` 锁脸/发型/体型/服装/配件/鞋靴 |
| 三视图裁脚 | 必带 `head to shoe soles fully visible`、`both feet clearly shown within` |
| 三视图加边框 | 排除 `decorative frame`、`divider lines` |
| 三视图随机文字 | 排除 `captions, watermark, logo, random typography`，但保留用户指定标记 |
| P值遗漏 | 末尾必须写所选风格P值 |
| 真人/CG混淆 | CG不改开头；真人三视图开头改 `Live action cinematic character reference sheet` |
| 风格名写正文 | 风格名只用于选P值，不进英/中提示词 |
| 流霞出金色 | 不得加 `gold/golden/gilded/gold leaf/brass/gold accents`，除非用户明确要 |
| 流霞出晚霞云霞 | 不得因风格名加晚霞/云霞/天空/日落等未指定环境 |

---

## 三、交付前静默检查

输出前自己过一遍，不要把检查清单甩给用户：

**人物普通图：**
- [ ] extreme long shot + camera further back + head to toe + both feet + 60% height + ample space + vertical composition 全在
- [ ] `--ar 9:16 --v 8.2 --p [P值]` 末尾正确
- [ ] 正文无连字符、无中文标点、无风格名

**人物三视图：**
- [ ] 一个角色，左侧正面头/颈/锁骨特写，右侧 strict front + strict back
- [ ] the same character 锁身份，head to shoe soles fully visible
- [ ] 三视图表/发型/体型/服装/配件/鞋靴一致
- [ ] 用户指定特殊标记保留，随机文字/logo 已排
- [ ] 武器/道具/边框/分隔线已排（除非用户要）
- [ ] 真人模式开头已换 `Live action cinematic character reference sheet`
- [ ] `--ar 16:9 --v 8.2 --p [P值]` 末尾正确

**场景图：**
- [ ] 无人物（除非用户要人物带场景）
- [ ] 广角 + 24/35mm + F5.6
- [ ] `--ar 16:9 --v 8.2 --p [P值]` 末尾正确

**全局：**
- [ ] 英文提示词 + 中文翻译两部分都输出
- [ ] 双横线参数，P值内连字符保留
- [ ] 流霞风格下无金色/晚霞语义
