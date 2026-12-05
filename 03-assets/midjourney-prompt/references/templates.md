# 完整模板

> 所有模板里的 `[所选风格P值]` 按用户选的风格替换：
> 国风 = `f8a500fa-4bc5-42c6-9c50-72092cc2a00c`
> 流霞 = `1s8nasu`
> 最终幻想 = `j43anr6`

## 目录
- [一、人物普通模式（9:16 白底全身）](#一人物普通模式)
- [二、人物三视图模式（16:9 左特写+右正背全身）](#二人物三视图模式)
- [三、场景图模式（16:9 广角）](#三场景图模式)
- [四、三视图信息整理顺序](#四三视图信息整理顺序)
- [五、三视图身份一致性规则](#五三视图身份一致性规则)
- [六、三视图材质灯光与特殊标记](#六三视图材质灯光与特殊标记)
- [七、三视图默认排除项](#七三视图默认排除项)
- [八、人物填充要点](#八人物填充要点)

---

## 一、人物普通模式

### 英文模板（CG 默认）
```
Cinematic extreme long shot full body character shot, camera positioned further back at waist height, entire body from head to toe fully visible, both feet clearly shown within the frame, character occupies about sixty percent of the frame height, ample space above the head and below the feet, vertical composition, eye level view, 35mm lens, F5.6 aperture, 1/125s shutter speed, dark fantasy epic hyper realistic CGI, Chinese ink wash aesthetic. [人物外貌与服装描述]. Studio lighting: soft key light from the front upper left, gentle fill light from the right, subtle rim light along his hair, shoulders, and robe to separate him from the background, cool neutral tone with warm undertones on the skin, soft shadow gradients falling naturally across the complex fabric layers and face, gentle contrast, subtle chiaroscuro. Pure white seamless background, no environment, no effects, no particles, isolated character design sheet, 8k resolution, highly detailed textures of [材质关键词], --ar 9:16 --v 8.2 --p [所选风格P值]
```

### 真人模式开头替换
把 `Cinematic extreme long shot full body character shot` 改成：
```
Live action cinematic extreme long shot full body character shot
```
其余内容不变。

### 中文模板
```
电影级超远景全身人物镜头，相机拉远并置于腰部高度，整个人物从头到脚完整可见，双脚清晰出现在画面内，人物约占画面高度六成，头顶与脚下留有充足空间，竖屏构图，平视视角，35mm镜头，F5.6光圈，1/125秒快门，暗黑奇幻史诗超写实CG风格，中国水墨美学。[人物外貌与服装描述]。摄影棚布光：柔和的主光从前方左上方打来，右侧有柔和的补光，发丝、肩部与衣物边缘有细微的轮廓光将人物与背景分离，冷中性色调，皮肤带暖色调，柔和的阴影渐变自然地落在复杂的衣物层次与面部，柔和对比，微妙明暗。纯白无缝背景，无环境，无特效，无粒子，独立人物设计图风格，8k分辨率，[材质关键词]纹理极致细腻，虚幻5引擎渲染，照片级真实，电影感景深 --ar 9:16 --v 8.2 --p [所选风格P值]
```
真人模式中文开头改为"真人电影级超远景全身人物镜头"。

### 人物普通图必带的全身露出检查清单
每条英文提示词必须包含：
- `extreme long shot full body character shot`
- `camera positioned further back`
- `entire body from head to toe fully visible`
- `both feet clearly shown within the frame`
- `character occupies about sixty percent of the frame height`
- `ample space above the head and below the feet`
- `vertical composition`

---

## 二、人物三视图模式

### 英文模板（CG 默认）
```
high precision 3D CG character reference sheet, 16:9 horizontal composition, seamless pure white background, one single character only. Left (50%): front facing head, neck and collarbone close up, emphasizing the requested face and necklace details. Right (50%): two complete full body views of the same character side by side, strict front view and strict back view, extreme long shot full body character shots, camera positioned further back, entire body from head to shoe soles fully visible, both feet clearly shown within the frame, ample space above the head and below the feet, natural arms hanging down. The three views show the same character with identical face, hairstyle, body shape, clothing, accessories and footwear. [identity and expression], [face and hair], [body and posture], [clothing], [accessories and identity marks], [materials and skin detail], [studio lighting and render finish], [style keywords from the six style library]. --no extra people, duplicate characters, extra faces, side view, three quarter view, cropped feet, missing back view, inconsistent identity, extra limbs, deformed hands, weapons, props, handheld objects, decorative frame, divider lines, captions, watermark, logo, random typography, dark background, colored background --ar 16:9 --v 8.2 --p [所选风格P值]
```

### 真人模式开头替换
把 `high precision 3D CG character reference sheet` 改成：
```
Live action cinematic character reference sheet
```
其余不变。

### 中文模板
```
高精度 3D CG 人物资产设定图，16:9 横版构图，纯白无缝背景，画面中只有一个角色。左侧（50%）：正面面部、颈部与锁骨特写，强调所需的脸部与项链细节。右侧（50%）：同一角色的两个完整全身视图并排，严格正面视图与严格背面视图，超远景全身人物镜头，相机拉远，整个人物从头到鞋底完整可见，双脚清晰出现在画面内，头顶与脚下留有充足空间，自然手臂下垂。三个视图展示同一角色，脸部、发型、体型、服装、配件与鞋靴完全一致。[身份与气质]，[脸部与发型]，[身体与姿态]，[服装]，[配件与身份标记]，[材质与皮肤细节]，[棚拍灯光与渲染完成度]，[六种风格库中的风格关键词]。--no extra people, duplicate characters, extra faces, side view, three quarter view, cropped feet, missing back view, inconsistent identity, extra limbs, deformed hands, weapons, props, handheld objects, decorative frame, divider lines, captions, watermark, logo, random typography, dark background, colored background --ar 16:9 --v 8.2 --p [所选风格P值]
```
真人模式中文开头改为"真人电影级人物资产设定图"。

### 固定构图规则
- 左侧是**正面**面部/颈部/锁骨特写，不用侧脸或四分之三脸。
- 右侧是同一角色的**严格正面全身 + 严格背面全身**并排。
- 三个视图的脸、发型、身材、服装、配件、鞋靴完全一致。
- 从头顶到鞋底完整可见，不能裁脚。
- 不加边框、分隔线、标题、拼贴装饰。
- 画面只有一个角色，不生成额外头像或重复人物。

---

## 三、场景图模式

### 英文模板
```
Cinematic wide angle panoramic shot, [scene description], [view description], wide angle lens, equivalent [focal length]mm, F5.6 aperture, 1/125s shutter speed, [style keywords]. [detailed environment description]. [color tone and texture keywords], cinematic depth of field, rendered in Unreal Engine 5, photorealistic --ar 16:9 --v 8.2 --p [所选风格P值]
```

### 中文模板
```
电影级广角全景镜头，[场景描述]，[视角描述]，广角镜头，等效[焦距]mm，F5.6光圈，1/125秒快门，[风格关键词]。[详细环境描述]。[色调与纹理关键词]，电影感景深，虚幻5引擎渲染，照片级真实 --ar 16:9 --v 8.2 --p [所选风格P值]
```

流霞风格只换 P 值为 `1s8nasu`，**不得因"流霞"加金色/金箔/晚霞/云霞等未指定内容**。

---

## 四、三视图信息整理顺序

把用户信息按下面顺序压缩，不要机械堆同义词：

1. **主体与构图**：角色数量、资产设定图、16:9、纯白背景、左特写+右正背全身。
2. **身份与气质**：年龄段、族裔、身高、体态、情绪姿态。
3. **脸部与发型**：脸型、五官、眼睛、妆容、肤色、发型。
4. **体型结构**：肩颈、锁骨、肌肉、腰臀比例、腿、站姿。
5. **服装**：上装→下装→护具→鞋靴，写颜色、结构、长度、可见材质。
6. **配件与标记**：首饰、纹身、腰带、微包（归角色本身，不当道具删）。
7. **材质与灯光**：只写能产生可见结果的材质反应、棚拍灯光、轮廓光、接触阴影。
8. **排除项与参数**：排除错误视角/重复人物/裁切/道具/随机文字，末尾放参数。

---

## 五、三视图身份一致性规则

- 用 `the same character` 锁三视图同一身份。
- 最容易漂移的锚点写死：脸型、眼睛颜色、发色、发型、身高体型、关键服装结构、独特标记。
- 正面和背面都要描述：后脑发型、后领、背部服装结构、后腰配件、裙摆/下装背面、鞋靴。用户没给就**克制地设计补全**，但要和正面一致，不能声称参考图证明了不可见细节。
- 数字身材参数（胸围/腰围/臀围）只有用户明确给才写，不要自己加。
- 项链、耳坠、纹身、手环、腰带是角色资产，**不要**当额外道具删掉。

---

## 六、三视图材质灯光与特殊标记

### 材质反应词（按需选用，不要堆）
- 皮肤：`natural pores, subtle freckles, restrained blush`
- 头发：`clear individual strands, soft flyaways`
- 合成材料：`matte synthetic response`
- 织物：`visible weave, soft layered drape`
- 金属：`restrained silver reflections, engraved surface detail`（流霞风格下不要默认金色）

### 默认棚拍灯光
冷白主光 + 克制补光 + 干净轮廓光 + 自然接触阴影。不要同时堆多个冲突渲染器/镜头/光效/粒子/分辨率口号。

### 特殊字母/符号/纹身/徽记
- 明确写成角色设计里的几何标记，例如：`a clean geometric L shaped insignia integrated into the jewelry and tattoo`。
- 排除项保留 `random typography, captions, logo`，不要用宽泛的 `--no text`（会把用户要的标记也排掉）。

---

## 七、三视图默认排除项

```
--no extra people, duplicate characters, extra faces, side view, three quarter view, cropped feet, missing back view, inconsistent identity, extra limbs, deformed hands, weapons, props, handheld objects, decorative frame, divider lines, captions, watermark, logo, random typography, dark background, colored background
```

按用户需求增删：
- 用户要武器 → 从排除项删 `weapons`，正文配件区加武器细节。
- 用户要特殊字母标记 → 保留 `random typography` 等，不要加 `text`。
- 用户不要武器 → 保留上述排除项，正文不写武器。

---

## 八、人物填充要点

| 项目 | 说明 |
|---|---|
| 外貌 | 面容特征、发型、眼睛、肤色、胡茬 |
| 服装 | 层次、材质、配色、磨损、刺绣纹样 |
| 配饰 | 腰带、玉佩、葫芦、布囊、护腕 |
| 武器 | 可选，按需加或删 |
| 材质 | 布料/皮革/金属/银器/竹材/丝绸/刺绣 |
| 色调 | 橙青/冷蓝/暖金/绿紫/灰暗 |
| 纹理 | 水面/石材/金属/布料/花瓣/雾气 |

---

## 九、用户默认：5格角色三视图（首选）

> 这是用户自己定的标准资产图布局，**出人物三视图时默认用这个，不是上面第二节的2格版**。2格版（左特写+右正背）仅在用户明确说"旧版/2格"时才用。

### 布局说明（5格）
- **左格**：正面全身，无头裁切（切到脖子），展示前装全貌。
- **中格**：侧面全身，无头裁切（切到脖子），展示侧面轮廓与服装厚度。
- **右格**：背面全身，**保留头部**（看后脑勺发型、后领、背部结构）。
- **右上格**：正脸大特写（面部五官、眼神、皮肤纹理）。
- **右下格**：3/4侧脸特写（展示面部立体感与鬓角）。
- 5个格是同一个角色，脸/发型/身材/服装/配件/鞋靴完全一致；光线、色调、材质全图统一。

### 英文模板
```
high precision 3D CG character reference sheet, 16:9 horizontal layout, seamless pure white background, one single character only, five panels arranged in a grid. Left panel: strict front view full body, cropped at the neck to show full front outfit. Middle panel: strict side view full body, cropped at the neck to show side silhouette and garment thickness. Right panel: strict back view full body, head included to show back of hairstyle, back collar and rear clothing structure. Upper right small panel: front facing facial close up, clear eyes, skin pores and hair strands. Lower right small panel: three quarter facial close up showing cheekbone and jawline. All five panels show the identical character with consistent face, hairstyle, body shape, clothing, accessories and footwear. [identity and expression], [face and hair], [body and posture], [clothing front side back], [accessories], [materials and skin detail], soft studio lighting, consistent color tone across all panels, 8k resolution. --no extra people, duplicate characters, inconsistent identity, cropped feet, extra limbs, deformed hands, text, captions, watermark, logo, frame borders, divider lines --ar 16:9 --v 8.2 --p [所选风格P值]
```

### 中文模板
```
高精度3D CG人物资产设定图，16:9横版，纯白无缝背景，一个角色，五格网格布局。左格：严格正面全身，颈部裁切展示前装全貌；中格：严格侧面全身，颈部裁切展示侧面轮廓与服装厚度；右格：严格背面全身，保留头部展示后脑勺发型、后领与背部结构；右上小格：正脸大特写，清晰眉眼、皮肤毛孔与发丝；右下小格：3/4侧脸特写，展示颧骨与下颌线立体感。五格为同一角色，脸部、发型、身材、服装、配件、鞋靴完全一致。[身份与气质]，[脸部与发型]，[身体与姿态]，[服装正侧背]，[配件]，[材质与皮肤细节]，柔和棚拍灯光，五格色调完全统一，8k分辨率。--no extra people, duplicate characters, inconsistent identity, cropped feet, extra limbs, deformed hands, text, captions, watermark, logo, frame borders, divider lines --ar 16:9 --v 8.2 --p [所选风格P值]
```

真人风格开头把 `high precision 3D CG character reference sheet` 改成 `Live action cinematic character reference sheet`。

---

## 十、用户默认：3格场景三视图

> 出场景资产图时默认用这个3格版，不是单张广角。三格必须光线、色调、材质完全一致。

### 布局说明（3格）
- **左格**：正面全景（场景全貌，主角视角）。
- **中格**：侧面视角（从侧面看场景纵深与空间关系）。
- **右格**：细节特写（局部材质、关键道具、纹理细节）。
- 三格光线方向、时间、天气、色调完全一致，只是视角不同。

### 英文模板
```
cinematic environment reference sheet, 16:9 horizontal composition, three panels of the same location with identical lighting, color grade and time of day. Left panel: wide front establishing shot of the full environment, [scene description]. Middle panel: side angle view showing spatial depth and layering, same location. Right panel: macro detail close up of key texture and props, [material detail]. Consistent lighting direction, same weather and atmosphere across all three panels, cinematic depth of field, Unreal Engine 5, photorealistic, 8k resolution, --no people, text, watermark, logo --ar 16:9 --v 8.2 --p [所选风格P值]
```

### 中文模板
```
电影级场景资产设定图，16:9横版，同一地点三格视图，光线、色调、时间完全一致。左格：广角正面全景，展示场景全貌，[场景描述]。中格：侧面视角，展示空间纵深与层次，同一地点。右格：局部细节特写，关键材质与道具，[材质细节]。三格光线方向一致、天气氛围相同，电影感景深，虚幻5引擎渲染，照片级真实，8k分辨率，--no people, text, watermark, logo --ar 16:9 --v 8.2 --p [所选风格P值]
```
