# 推 GitHub 前待核对清单

> 本清单记录仓库整理后仍需人工确认或手动处理的事项。已自动完成的剥离工作见文末「已处理」。

## 一、隐私与素材（上线前必查）

- [x] **`talking-head-cover/references/cover-retrospective-20261130.md`、`cover-retrospective-20261201.md`**：已核对，两份文件只有规则沉淀，无本人出镜照片、账号昵称、粉丝数、私信截图。文中"413万/512万"是要求剥离的参照数字示例，不是真实数据。
- [ ] **`video-reverse-prompt/references/case-lior-newcomer.md`**：文本已核对，无账号、联系方式或个人 ID；但片源与人物权属无法从仓库判断，仍待你确认是否保留完整案例细节。
- [x] **`hand-drawn-cover/examples/*.png`**：两张均为剪影占位图，无真人脸、账号、二维码或私信截图。
- [x] 全仓复扫本机用户名、手机号、二维码、个人账号 ID：无 `C:\Users`、`Administrator`、手机号或二维码；剩余命中均为通用模板词与第三方外链。

## 二、协议与署名

- [x] **Punk 三件套**（`punk-cover`、`punk-avatar`、`punk-ip-video-cover`）：为 source-available、非商用免费协议，商用需向原作者 `adrian.pduck@gmail.com` 书面授权并付费。已复核：四份协议文件保留完整，根 README 明确混合协议，未宣称整套仓库 MIT。
- [ ] **`punk-cover`、`punk-avatar` 根目录无独立 LICENSE**：它们受母仓库 Punk Skill 协议覆盖；如要单独分发，需从母仓库补齐协议文件。
- [ ] **`cheat-on-content`**：MIT，保留其自带 LICENSE；适配器（B站/视频号/小红书/LinkedIn 爬虫）README 已声明不逆向签名、不读取客户端数据，发布前再核一遍合规口径。
- [ ] **`baimo-skill`**：内嵌 three.js r180 及 OrbitControls / TransformControls，保留 `vendor/LICENSE-three.txt`；外部方法来源见 `references/wai-bu-fang-fa-lai-yuan.md`，确认外链与归属表述无误。

## 三、路径与引用

- [x] **`hand-drawn-cover/README.md`** 旧 clone 地址已改为 `github.com/aixiaxue2003/ai-drama-toolkit` 与通用 `cp -r` 安装命令。
- [ ] `xingying-fenjing-v3-0/知识库/...` 内有外部参考链接（Scenario Skill、DPA 拾音等），确认链接有效、归属表述合规。
- [ ] 各技能 `references/`、`styles/` 内若引用了仓库外私有模板（如本地 `templates/09_...`、`10_...`、`11_...`），上线前确认这些模板要么已纳入仓库、要么改为通用表述；当前已把被引用的公共基线与 camera-50 镜头库迁入 `shared/`。

## 四、去重与结构

- [ ] 源目录中 `Punk-Skill/`（母仓库全量副本）与本仓库 `01-cover/` 下三份 punk 技能重复；本仓库只保留 `01-cover/` 内版本，不再把母仓库副本整包纳入。
- [ ] 源目录 `styles/` 与 Punk 内样式表重复，未纳入本仓库；如后续要补样式库，从 Punk 母仓库按协议一并带入并保留署名。
- [ ] `voice-casting-director/voice-casting-director/` 存在一层嵌套目录，确认运行时路由能正确定位 `SKILL.md`，否则扁平化。

## 五、发布前自检命令

```powershell
# 1. 复查残留私有路径
Get-ChildItem -Recurse -File -Include *.md,*.py,*.js,*.json,*.yaml |
  Select-String -Pattern "C:\\Users|Administrator|DoubaoWork|D:\\素材|_core"

# 2. 复查图片素材清单（人工过一遍可公开性）
Get-ChildItem -Recurse -File -Include *.png,*.jpg,*.jpeg,*.gif,*.webp

# 3. 初始化仓库并首次提交（确认无嵌套 .git）
git init
git add .
git commit -m "init: snow-skills AIGC 短剧创作技能集"
```

## 已自动处理

- 剥离对私有 `_core/` 底稿的依赖：公共基线迁入 `shared/`，被引用的 camera-50 镜头库迁入 `shared/libraries/camera-50/`。
- `vidu-base.md` 去项目化：移除具体项目角色名、年代县城设定、私有模板路径；角色基调与年代设定要求写回各自项目文档。
- `asset-store.md` 本机 D 盘路径改为通用占位目录。
- `cheat-on-content` 中 DoubaoWork / Windows 专属适配改为通用环境对照口径。
- 移除 `hand-drawn-cover` 内嵌的原仓库 `.git` 元数据，避免仓库嵌套。
- 根目录 `LICENSE` 从 MIT 改为 PolyForm Noncommercial 1.0.0（个人非商用免费、商用付费），新增 `COMMERCIAL-LICENSE.md`；`cheat-on-content` 自带 MIT 与 Punk 三件套协议保持不变。
