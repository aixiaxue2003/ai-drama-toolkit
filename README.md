# ai-drama-toolkit · AIGC 短剧创作技能集

![License: mixed](https://img.shields.io/badge/license-mixed-blue)

一套面向 AI 短剧 / 短片创作的自建 Skill 集合，覆盖**封面出图 → 剧本 → 分镜 → 表演动作 → 配音 → 成片反推**的完整流水线。各技能为独立提示词与方法论包，可单独取用，也可按流水线串联。

> 适用：Vidu / Seedance / Kling / MJ 等视频与图像生成模型的提示词撰写、分镜组织、封面设计与内容复盘。

## 目录结构

### `01-cover/` 封面出图
| 技能 | 定位 |
|---|---|
| `hand-drawn-cover` | 手绘马克笔风口播封面（3:4 + 4:3） |
| `talking-head-cover` | 真人出镜口播 / 观点类封面（粗描边大标题） |
| `punk-cover` | 朋克风文章 / 社媒封面 |
| `punk-avatar` | 朋克风头像 |
| `punk-ip-video-cover` | 真人 IP 视频封面（多风格样式库） |

### `02-storyboard/` 剧情脚本与分镜（按流水线分层）
| 子目录 | 技能 | 定位 |
|---|---|---|
| `01-script` | `screenplay-writing` | 小说 / 创意改编剧本、人物小传、分集大纲 |
| `01-script` | `retention-hook` | 短视频高留存开场（钩子）设计与改写 |
| `02-shot-list` | `beat-storyboard` | 按冲突 / 情绪节拍切分镜 |
| `02-shot-list` | `xingying-fenjing-v3-0` | 长剧分镜管理、资产绑定、双栏分镜表 |
| `02-shot-list` | `vidu-shortfilm-production` | Vidu 真人实拍短片工业化流程 |
| `02-shot-list` | `warm-shortfilm-storyboard` | 温情短片 7 镜头情绪曲线分镜 |
| `02-shot-list` | `pov-short-film-generator` | 第一人称视角沉浸式短片 |
| `03-acting-action` | `alive-acting-prompts` | 人物活人感表演层 prompt 改写 |
| `03-acting-action` | `epic-combat-prompt` | 高燃 3DCG 打斗提示词 |
| `03-acting-action` | `gaoran-combat-0928` | 打斗提示词范本骨架与负面清单 |
| `04-voice-casting` | `voice-casting-director` | 配音角色音色档案（五层结构） |
| `05-reverse` | `video-reverse-prompt` | 成片反推分镜表与逐镜提示词 |

### `03-assets/` 资产图规范
| 技能 | 定位 |
|---|---|
| `midjourney-prompt` | 角色 / 场景资产图提示词（三视图规范，MJ / Vidu 双版本） |

### `04-toolkit/` 工具型
| 技能 | 定位 |
|---|---|
| `baimo-skill` | Three.js 场景白模 / 分镜站位导演台 |
| `cheat-on-content` | 打分 → 盲预测 → 复盘 → 进化 rubric 的内容闭环 |

### `shared/` 公共基线（各技能共用，不单独安装）
- `style-baseline.md` 画风底线与禁 AI 味口径
- `vidu-base.md` 视频提示词基础口径（通用版，已去项目化）
- `asset-specs.md` 角色 / 场景资产图规格
- `asset-store.md` 素材落盘与命名规范
- `libraries/camera-50/` 50 套电影级运镜 / 光影 / 构图库

## 协议说明（重要）

本仓库为**混合协议**，各子技能以其自带 LICENSE 为准：

- **个人非商用免费 / 商用付费**：无独立协议的自建技能按根目录 `LICENSE`（PolyForm Noncommercial 1.0.0）发布；个人研究、学习、爱好、非营利用途免费，商用需另行付费授权，见 [COMMERCIAL-LICENSE.md](COMMERCIAL-LICENSE.md)。
- **MIT**：`cheat-on-content` 自带 LICENSE，仍按 MIT 发布，不受根目录协议影响。
- **Punk 自定义协议（source-available，非标准开源）**：`punk-cover`、`punk-avatar`、`punk-ip-video-cover` 受 Punk Skill Personal Use License 约束——个人非商用免费，**商用需书面授权并付费**。三份技能目录内均有 `LICENSE` 说明；完整条款（个人使用许可、商用授权流程、第三方声明）见 `01-cover/punk-ip-video-cover/` 下的 `LICENSE`、`LICENSE-PERSONAL.md`、`COMMERCIAL-LICENSE.md`、`THIRD_PARTY_NOTICES.md`。
- **第三方依赖**：`baimo-skill` 内嵌的 three.js 及其控件遵循其原始许可，见 `04-toolkit/baimo-skill/templates/threejs-director/vendor/LICENSE-three.txt`。

## 使用方式

1. 选定流水线环节对应的技能目录。
2. 读取该目录下 `SKILL.md`，按其触发词与流程执行。
3. 涉及画风、画幅、资产规格、落盘命名时，回链 `shared/` 对应基线文件。
4. 各技能内 `references/`、`styles/`、`libraries/` 为参考层，按需读取，不必整包载入上下文。

## 本地开发

- 脚本多为 Python；`.sh` 脚本需在对应 shell 环境复刻等价逻辑。
- 新增技能请遵循既有结构：`SKILL.md`（主入口）+ `references/`（参考资料）+ 必要的 `scripts/`。
- 公共口径变更统一改 `shared/`，不在各技能正文重复复述。
