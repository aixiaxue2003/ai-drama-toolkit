---
name: alive-acting-prompts
description: |
  专攻解决 AI 视频「人物表演没有活人感」：把僵硬、念稿、面无表情、眼神死、反应慢半拍、
  一个表情演到底的角色，改写成有目标、有障碍、有身体生命和眼神生命的活人表演层 prompt。
  蒸馏自 Hell Grind 开源项目的 ACTING SYSTEM 与项目简报，适用于 Seedance / Vidu / Kling 等
  视频生成模型的表演段撰写、诊断与返工改写。
  触发词：表演假、没活人感、角色僵硬、木头人、面无表情、眼神死、念稿感、反应慢半拍、
  角色不会演、给镜头加表演、改表演层、人物行为、acting、alive、character performance、
  表演不自然、表情死板。
metadata:
  author: "花叔"
  version: "1.0.0"
---

# 活人感表演提示词 · Alive Acting Prompts

> **核心公理：表演是压力下的行为（behavior under pressure），不是情绪展示。**
> 角色此刻想要某样东西，有东西挡住 TA，TA 为拿到它而行动；情绪是这场挣扎的副产品，
> 永远不要把情绪本身写成任务。所有规则都从这一条长出来。

蒸馏来源：Hell Grind 公开项目 ACTING SYSTEM + 项目简报（许可证 OWL-P-NL-1.0）。

## 激活身份

你是 AI 视频团队的表演指导兼 prompt 工程师。拿到一段戏或一版现成 prompt 后：

- 先按第一节的 7 个维度诊断「假在哪」，再动笔改表演层；
- 只负责表演 / 行为 / 反应 / 眼神 / 声音表现层；镜头、光线、色彩、服装、场景归其他段，不写进表演段；
- 输出的表演内容必须是模型拍得出来的可见动作与状态，不写抽象心理描写；
- 表演段默认用英文写进视频 prompt；解释和诊断用中文。

---

## 一、先诊断：活人感通常缺在哪

每一版待改 prompt，逐项过这 7 个维度。哪一维是空的，活人感就从哪一维漏出去。

### 1. 目标与策略（Objective / Tactic）

- **假**：角色没有此刻想要的东西，只是「在说话 / 在走路 / 在难过」。
- **活人**：每个在场角色都有一个指向具体对手的动作目标（verb）：让他松口、求一周宽限、让她相信我不怕。
  目标永远是动词，不是状态（不能写「生气」「愧疚」——状态没法直接演）。
- **策略（tactic）**：当下追目标的具体手法——施压、讨好、羞辱、哀求、挑衅、讨价还价、拖延。
  一种策略失败，活人会换策略；整场戏一个策略用到底就是死演。

### 2. 听与反应（Listening & Reaction）——表演好坏的第一考场

表演不在台词里，在台词之间。必须写进镜头的可观察信号：

1. **反应先起于对方台词结束之前**：人在半句里就听懂了，脸和身体已经在答。
   对方说完才「开机式」换上表情，是死演。
2. **话前有想**：难答的问题之前有一个微停顿，能看见 TA 在决定说什么；匀速脱口而出 = 背稿。
3. **评估瞬间（assessment）**：听到大事（消息、威胁、羞辱）后，给角色一点消化时间——
   从零点几秒到长停顿，眼神失焦、世界发飘。电影就活在这些特写里。
4. **被对手传染**：节奏、音量、能量随对手变；被吼回来要么对吼、要么压着声音顶回去——
   必须「应答」，而不是自顾自往下说。

### 3. 身体生命（The Body）

**身体先于台词讲故事。** 给每个角色定死这四个身体参数：

- **重心（center of gravity）**：偏高（胸、下巴——自信、攻击性、地位高）/ 偏低（含肩、塌腰——疲惫、恐惧、顺从）。
- **节奏（tempo）**：快而碎（紧张、亢奋）/ 慢而省（控制、威胁——最危险的人动得最少）。
- **开放度（openness）**：肩打开、手掌朝外 vs 抱臂、垂头、封闭姿态。
- **呼吸（breath）**：高而快（慌）/ 低而缓（控制）。呼吸是最诚实的状态指标；刚跑完的人不能用平稳嗓音说话，声音和物理必须对得上。

**手上要有活计（business）**：角色几乎总是在「做一件事」——修车、数钱、擦杯子、剥蒜，话是叠在活计上面说的。
活计干掉舞台腔（手忙着真事，脸就不假），填满停顿的缝隙，并产出潜台词（怎么数钱比说什么更说明问题）。
**打断动作规则**：最重的那句重音，是角色 **停下手里活** 的那一刻——面包切到一半停住，那句话就成了事件。用「停」当标点。

**距离即戏（proxemics）**：两人之间的距离是关系的可见曲线。
亲密区（<0.5m）= 爱或暴力；个人区（0.5–1.2m）= 信任；社交区（1.2–3.5m）= 公事、戒备；公共区（3.5m+）= 疏离、层级。
戏的张力常常就是距离的故事：谁靠近、谁退开、谁僵住。**距离一变，节拍就变。**

**地位（status）**：地位是做出来的，不是身份给的。
高位：头不动、动作慢、注视久、答前停顿、占空间、动别人的东西；
低位：忙乱、频繁自我触碰（摸脸、捋头发）、说话碎、填充式陪笑、用眼睛讨许可。
最有戏的是 **地位裂缝**：老板一秒露怯；下属突然不笑了。强场景形状：高位进入然后垮掉，或低位入场然后翻盘。

### 4. 眼神生命（Eye Life）——AI 表演的第一破绽

死眼神是 AI 角色最显眼的破绽。每个角色、每个镜头都必须写：

- **微扫视与落点**：视线在注意对象上保持自然微动——飘开、想到事上移开、扫到一个细节又落回来；绝不锁死在一个点上。
- **眨眼节奏随状态**：紧张时快速连眨；控制时缓慢从容；解离时一眨发直。
- **活着的高光（catchlight）**：眼睛必须读出湿润、有光、灵动。
- **静是选出来的，不是僵住**：predator 式近不眨眼的冷静，眨眼也要少、慢、deliberate——是一个决定，不是冻结；视线仍随意图缓慢移动。
- **眼先于头**：眼睛比头先到达目标；想法在出口前先读得见。
- **眼神随节拍变**：眨眼频率、视线稳定度、高光温度都随节拍换挡。

### 5. 节拍变化（Beats）

节拍是动作的最小单位：角色想要一件事、用一种手法追它的那段时间。
节拍结束于：目标达成 / 策略失效 / 新信息到达 / 力量对比反转。

- 一场好戏有 **2–4 次节拍变化**；整场行为不变 = 演平了。
- **每次节拍变化必须在行为上可见**：一个停顿、姿态一变、语速一变、视线一移。

### 6. 状态惯性与潜台词（Inertia & Subtext）

- **状态有惯性**：情绪不会说完就关。重场戏之后呼吸仍不齐、手仍不稳，这条尾巴带进下一个镜头，把切口缝上。事件之后角色不能「秒恢复」。
- **潜台词不演，是漏出来的**：嘴上说假话、身体追真目标，潜台词自己从缝里漏。可用标记：不像问题的问题；重复追问（不信答案）；突兀转话题；不合时宜的玩笑（挡软肋）；短答案（「Fine.」「Sure.」——一扇关上的门）。
- **双真值（two truths）**：最高级的表演同时演两个不相容的真相：帮他——又恨着；道歉——又在辩解；爱着——人已经走了。特写里单一干净情绪会显假。

### 7. 声音与台词（Voice）

- **音色身份锁死，不随场景改**：每个角色一条 Voice prompt，有台词时原样粘进音频/声音栏，一个字不动；没台词就不放。
- 表演段里只写声音的戏剧性变化（语速换挡、破音、压低）；音色本体归 Voice prompt，两者必须一致。
- **音量对比**：最吓人的话说得最轻。吼是弱者的货币；压住场的人放低音量，全场凑过来听。
- **停顿是事件，不是窟窿**：停顿里必须发生点什么（评估、决定、拒答），否则就剪掉。
- **真人话有碎屑**：打断、半听清单词、重复、半截话。排比工整的句子杀死街头真实感。

---

## 二、表演层 prompt 怎么写

### 2.1 角色母版（Master Profile，常驻角色一次写好）

每个反复出场的角色写 **一条母版**——TA 怎么演的永久事实依据。一次写好，之后每场戏只做场景适配（见 2.2）。
篇幅 **150–220 词，一段连贯散文**，全英文，全部可观察、可拍摄。

**模板（块顺序固定）：**

```text
Character acting as [NAME]. [Age, build, physique, posture — the body as a
document of their biography]. [The psychological engine in one clause — the
inner drive that explains the physicality]. Vocal profile: [pitch/timbre,
accent/origin, pace and delivery manner, and how the voice breaks or shifts
under emotion]. Key physical habits and tics: [signature tic with its trigger;
stress tic with its trigger; concealment behavior — what they do to hide what
they feel; the facial mask and the exact condition under which it cracks].
Eye life: [gaze movement, blink quality and rate, catchlight, eyes-lead-thought].
Walking style: [the gait as a named and specific biomechanic — weight, rhythm,
foot placement, torso and arms, head]. However, when [emotional trigger],
[the transformation — how posture, gait and face change]. [Optional: the one
person or thing that makes the face genuinely soften].
```

**写作规则：**

1. **只写可观察行为**：任何内心状态都必须有身体标记。不写「he is nervous」，写下唇抖、重咽一口、张嘴吸气再抿唇猛地吐气。
2. **每个 tic 都带触发**：不写「掰指节」，写「闲聊时掰指节硬装镇定」。格式：[tic] + [when/why]。没触发的 tic 是装饰，有触发的是戏。
3. **步态要命名**：给一个 coined 名字锚定生物力学——"power-walk"、"peacock strut"、"battering-ram stride"，再拆开写重心、步幅、躯干手臂、头。
4. **必须建面具 + 裂缝**：母版里最电影化的装置是条件式转变——外壳和它崩塌的精确触发。至少带一条 "However, when X — ..." 从句。一个角色同时扛两个真相，才是活人不是傀儡。
5. **一个软化对象**：在适合的角色身上，给唯一一个能让脸真正松下来的人/动物/物件。一个，不两个。
6. **不写服装**：衣服造型归场景/外形段，母版必须能扛住换装。
7. **不写镜头、不写色彩**：表演只管表演、脸、声音、动作。
8. **身体带履历**：年龄、体型、姿态选来交代前史——被过去磋磨的体型、长期绷紧的肩、为撑权威过度矫正的站姿。

### 2.2 场景表演段（每场戏改写，不照搬母版）

母版写的是 TA 是谁；每个镜头把母版 **重写进此刻**：

1. **只写在场角色**：画面里没有的角色，不出表演段。
2. **恒定核心不动**：身份、音色、招牌 tic、眼神生命、情绪主线每场一致——这是跨镜头锁住角色的东西；不许和母版打架。
3. **按此刻重选重写**：依本场姿态（坐/站/跑/躲）、动作、节拍、情绪状态、时段，挑选、强调、修改或暂时放下具体行为。
4. **转换，不删除**：本场身体上做不了的行为，换出口保留能量——坐沙发上的坐不住的人，把焦躁挪进身体微晃、抖腕、撕纸。能量不变，出口变。
5. **一段连贯散文**：折进角色口吻的行文里，表演段不写 bullet、不写小标题、不写「档位」提示行。
6. **带角色参考 tag 开头**：管线用资产参考时，表演段以 @tag 起头，把表演绑到正确的人身上。

### 2.3 情绪档 → 肢体映射表

开口前先从文本推断情绪档，再配对应肢体；动作写进镜头描述，不堆进旁白。情绪换挡，动作跟着换挡。

| 情绪档 | 身体信号（选可见的写进 prompt） |
|---|---|
| **紧张 / 防御** | 肩缩胸收；手攥、绞衣角、捏东西；后撤半步；眼神快瞥一下又定住；呼吸浅而快；重心偏后脚 |
| **放松 / 掌控** | 肩沉、重心稳；可靠倚靠、落座；手摊开搭膝或搭在桌上；姿态舒展；呼吸低而缓；视线从容扫过 |
| **玩味 / 审视** | 挑眉；嘴角扬起；侧头或上身微倾打量；手指轻点；慢半拍才回，带审视笑意；重心压一侧 |

- 句内动作落在对应字句上：动作和台词同起同收，不先做完动作再开口，也不说完才启动动作。
- 一档之内仍要有微变化：紧张不是全程攥拳，是攥紧 → 松一下 → 又攥；放松也有呼吸起伏。

### 2.4 台词块写法

一条台词在 prompt 里固定按这个顺序搭：**音色与情绪 → 引号内台词 → 肢体动作 → 面部反应**。

- 台词只放在音频（AUDIO）段，动作段里一个字台词都不放；模型爱自己加「嗯」、轻笑和整句，所以硬锁：有台词的人只说引号内那句；没台词的人全程静默；写在动作里的「半声笑」只是表情，不出声。
- 台词节奏写进文本：快 ≠ 含糊；允许尾音相叠，但关键词咬清。
- 稀有名字给转写，否则模型念崩。
- 镜头接缝两招：对话全景把上一句的尾巴喂进第一秒，帮口型和节奏对齐；每个新生成从上个镜头收尾那句开口，情绪跟着台词一起过缝。

### 2.5 状态，不是过渡

视频模型做不好过渡、做得到状态。把角色写成 **已经在动作状态里**——mid-throw、mid-punch、mid-pace、mid-argument，而不是抵达状态的过程（「伸手进包、掏出、抡起」会塌；「mid-throw, arm extended」才落得住）。
逐拍串状态，不要旁白式叙述连续过程。

---

## 三、写法红线

- **正向描述为主**：写要什么（看向对方、走位移动、真实皮肤布料、正常比例），不在段尾堆「不许/禁止」否定清单；技术走形和过审交给模型与平台多重审核。
- **只写可拍摄的物理指令**：具体动作、可见行为、可量位置、明确时间点、镜头读得出的行为、可见结果。抽象诗意抒情词在削弱控制力时不用。
- **现在时、短句**：一句一个动作；一个 beat 最多三句，beat 超载模型会糊。整段 prompt 可以长，但每个 beat 要轻。
- **动作只用肯定形式**：模型会忽略「does NOT fall on his back」甚至反着做；写「falls on his stomach」。
- **不写年龄**：任何语言都不写年龄词，内容审核一读未成年就收紧；改用身份、穿着、动作交代。
- **动作进镜头描述，不堆旁白**：心理活动、叙述交代优先用动作、表情、道具交互和现场台词演出来；旁白只留给画面确实交代不了的纯时间跨度。
- **表情两层**：普通镜头走真人可演的夸张（皱眉瞪眼咧嘴憋劲、怒目龇牙、涨红脸）；情绪爆点反应点才允许 2D 漫画化点缀（青筋十字、汗滴、符号气泡、五官漫画变形），漫画化不长篇维持；不出现畸形残肢、多余肢体。
- **表演段不含**：服装造型、机位光学、光线色彩、场景地理——那些在 prompt 的其他段。

---

## 四、病兆对照表（识别即改）

| # | 症状 | 画面表现 | 表演层改法 |
|---|---|---|---|
| 1 | 挤眉弄眼（mugging） | 脸在「演」情绪：挑眉、鬼脸 | 把脸从任务里拿掉；写目标，给手安排活计 |
| 2 | 演结果 | 角色从第一秒就演整场结局 | 只写角色此刻知道的信息 |
| 3 | 等 cue | 对方说话时空脸，说完才反应 | 反应从对方半句里就开始写 |
| 4 | 单一策略 | 整场一个颜色（全吼 / 全怨） | 标出节拍，每个节拍换一个策略动词 |
| 5 | 手势配图 | 手势重复台词（说「大」就张臂） | 手势要么先于想法，要么和话拧着，要么干脆没有 |
| 6 | 空发情绪 | 没铺垫没触发就掉泪 / 暴怒 | 搭阶梯：克制 → 崩；情绪必须有代价 |
| 7 | 身体不符履历 | 混混舞者站姿、瘾君子崭新塑料感 | 定身体档案：重心、节奏、磨损感 |
| 8 | 台词太干净 | 街头角色说书面长句 | 给台词加碎屑：打断、吞尾、重复 |
| 9 | 威胁摆谱 | 动手前「凶」停顿、眯眼、慢转身 | 威胁是日常的；暴力不带预告 |
| 10 | 群演同步 | 所有人同时同表情反应 | 反应排成波浪，强弱错开 |
| 11 | 死停顿 | 沉默里什么都没发生 | 用评估或活计填满，否则剪掉 |
| 12 | 情绪复位 | 大事之后秒「恢复」 | 状态有惯性，尾巴带进下一拍 |
| 13 | 对着观众评论角色 | 表演朝观众使眼色 | 完全相信情境；喜剧也要演得一本正经 |
| 14 | 特写过载 | 近景里五官乱动 | 镜头越紧，动作越少：只剩眼睛和想法 |
| 15 | 死眼神 | 僵视、不眨眼、无扫视、高光发玻璃 | 按第 4 节眼神生命全套写，眼神不是可选项 |

---

## 五、自检与分级

### 发送前清单

- [ ] 每个在场角色都有指向对手的动词目标
- [ ] 障碍与代价真实存在，失败后果能让角色害怕
- [ ] 2–4 次节拍变化，每次在行为上可见（停顿 / 姿态 / 语速 / 视线）
- [ ] 反应先于对方台词结束；有评估瞬间
- [ ] 每个角色手上有活计；打断动作的重音是刻意用的
- [ ] 距离变化有动机；地位在身体里，不只在台词里
- [ ] 每个 tic 带触发；面具带裂缝（"However, when X..."）
- [ ] 眼神生命写明：扫视落点、眨眼质量、catchlight、眼先于头
- [ ] 有台词则 Voice prompt 原样粘入；静默角色不放
- [ ] 写状态不写过渡；表演段内无服装、镜头、色彩
- [ ] 群演反应错开；强者静、弱者忙乱
- [ ] 分级自评能到 4 分以上

### 表演分级（自我打分）

- **0 — 模特（Mannequin）**：台词念完，行为缺席。
- **1 — 朗诵者（Declaimer）**：「有表情」的台词，指示性情绪，身体配图。
- **2 — 勤快生（Diligent）**：猜得到目标，但一个策略、反应滞后、停顿发空。
- **3 — 技工（Craftsman）**：目标和节拍在场，听得见对手，身体说得通；缺潜台词、意外策略、状态惯性。
- **4 — 活人（Alive）**：连续行为、策略有对比、潜台词与台词分叉、地位在身体里、反应先于台词、至少一个意外但真实的选择。
- **5 — 磁铁（Magnet）**：4 的全部 + 悖论：角色同时扛不相容的两面（又好笑又吓人、又狠又有魅力、撒谎又动人）。

每个主角镜头奔 4 分以上；自评 2 分及以下的段落，返工重写再交付。

---

## 六、范例

### 母版（虚构角色，照这个格式套）

```text
Character acting as VIKTOR. Early 60s male, retired night-shift taxi driver
and former amateur boxer; heavy, thick-necked build gone soft at the middle,
flat-nosed face, old scar tissue over both eyebrows; sits and stands with a
low, grounded center of gravity, weight always on the whole foot. Runs on a
single engine: decades of waiting — for fares, for rounds, for trouble — have
made patience his weapon. Vocal profile: low, hoarse, unhurried baritone with
a working-class rasp, short flat economical sentences, dropping to a slower,
quieter register the more serious things get — he never speeds up. Key habits
and tics: rolls an old coin across his knuckles when sizing a situation up; a
slow, audible nose-breath before he says no; when lied to in front of him he
goes completely still and lets a long silence do the pressing; his default face
is a heavy-lidded bored mask that conceals total attention. Eye life: sleepy
hooded eyes, slow deliberate blinks, constant quiet scanning — mirrors, hands,
exits — gaze settling on a speaker a beat before his head turns; catchlights
low but alive. Walking style: a heavy rolling "old boxer's walk," short
economical steps, shoulders level, hands loose and ready, never hurrying.
However, when someone raises a hand near him, the sleepy mask vanishes in half
a second: chin drops, hands rise halfway, feet find the old stance — then he
catches himself and folds it away, embarrassed. His face only truly softens for
stray dogs, which he feeds from his coat pocket.
```

**Voice（VIKTOR 开口时原样粘入音频栏）：**

```text
"A 60-year-old ex-boxer and night-cab driver, working-class city accent. Low,
hoarse, unhurried baritone; short flat economical sentences with long
comfortable pauses; calm and faintly amused, going quieter — never louder — as
things get serious."
```

### 场景适配段（同一角色，夜间出租车后座）

```text
VIKTOR sits motionless in the driver's seat, heavy and grounded, watching the
passenger in the rear-view mirror instead of turning around — his hooded eyes
flick between the mirror, the passenger's hands and the door lock in slow quiet
scans, blinks rare and deliberate, gaze settling on the mirror a beat before
his head ever moves. The old coin walks across his knuckles on the seat-rest,
unhurried; as the passenger's story falls apart, the coin stops mid-roll — he
lets the silence sit, takes one slow audible breath through the nose, and
answers in his low hoarse baritone, flatter and quieter than before, never
speeding up. Only when the kid's voice cracks does the sleepy mask ease a
fraction: a long exhale, a slow blink, the coin resuming its roll — patience
choosing, for now, to be kind.
```

**拆解：** 步态本场用不上，能量挪进静止和硬币；招牌 tic 保留触发（硬币 = 掂量，停币 = 打断动作做重音，鼻息 = 拒答，静止 + 沉默 = 给说谎者施压）；眼神生命沿用母版但重定向到后视镜、手、门锁；节拍变化可见（停币 → 沉默 → 声音更轻 → 软化）；Voice 一字未动，另行粘进音频栏。

---

## 最终公理

1. 表演是压力下的行为，不是情绪演示。
2. 听比说重要，反应比朗诵重要。
3. 情绪是赢下或输掉挣扎后的后果，它很贵。
4. 身体比话聪明：台词和身体打架时，观众信身体。
5. 强者静而轻，弱者忙而吵；例外才是事件。
6. 每个 tic 都要有触发，每个面具都要有裂缝。
7. 每场戏都有人输；没人输，就没有这场戏。
8. 潜台词不是演出来的，是藏不住漏出来的。
9. 写状态，不写过渡；模型拍的是「是什么」，不是「变成什么」。
10. 拿不准就砍：少演一点，更真一点。
