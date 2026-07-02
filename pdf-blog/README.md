# SpaceX Blog 2.0 — 方案文档

## 一、核心理念

保留空间站风格的 **纯黑底色 / 全出血摄影 / 白色大字 / 薄规则线**，但内容从"产品路演"改为"个人叙事"。

| 维度 | 1.0 (PPT) | 2.0 (Blog) |
|------|-----------|------------|
| 底色 | 纯黑 #000 | 纯黑 #000 |
| 图片 | 自然/太空摄影 | **你自己的摄影/生成图** |
| 内容 | 路演卖点 | 个人叙事 + 技术文章 |
| 动态 | 静态 PDF | 网页动画 + Scroll-driven |
| 视频 | 无 | Seedance 片段内嵌/链接 |
| 产出 | PPTX + PDF | **HTML Site + Seedance Prompts** |

## 二、结构设计

### 页面骨架

```
Home       — 全屏 Hero（你的一句话定位 + 背景大图渐变遮罩 + 数字统计）
About      — Stat Stack（履历数据）+ Split Text（简介）
Posts      — 文章卡片网格（纯白标题 + 薄线分隔）
Post/[slug] — Split Text + 全出血图片穿插（Typographic 极致排版）
Projects   — Product Card 矩阵（每个项目一张卡片）
Gallery    — Full-bleed 图片墙（你的摄影/作品）
Contact    — 纯黑 + 一句话 + 链接
```

### 视觉元素（从 1.0 直接继承）

- `.scrim` 渐变遮罩 — 文字永远坐落在纯黑区域
- `.headline` 大写轻量标题 — font-weight 300 + 宽字距
- `.stat__num` 白色大数字
- `.card__spec` 标签/值矩阵
- `.bullet` 大字 bullet
- 1px rgba(255,255,255,.22) 分隔线

## 三、技术栈

| 层 | 技术 | 理由 |
|----|------|------|
| 框架 | **Astro v6** (已有) | 零 JS 默认输出，MDX 内容 |
| 动画 | **Scroll-driven 动画** (原生 CSS) | 无需 Framer Motion，减 JS |
| 动态 | **View Transitions API** | 页面间平滑过渡 |
| 图片 | **你自己拍的 + gpt-image-2 生成** | 不用 Pexels，全个人化 |
| 视频 | **Seedance 嵌入/外链** | 每个 post 可附带视频片段 |
| 字体 | Saira + Archivo (从 skill 借) | 保持字体一致性 |
| 发布 | GitHub Pages (已有) | 不变 |

### Scroll-driven 动画方案（替代 Framer Motion）

原生 CSS Scroll-driven Animations 已经支持：
```css
@keyframes fade-up {
  from { opacity: 0; transform: translateY(40px); }
  to   { opacity: 1; transform: translateY(0); }
}
.section {
  animation: fade-up linear both;
  animation-timeline: view();
  animation-range: entry 0% entry 50%;
}
```
这样所有"进入视口时渐入"的效果变成纯 CSS，零 JS。

## 四、Blog 2.0 实施步骤

### Step 1: 视觉层改造（不动内容）
- 在现有 blog 上加一个新的 CSS 主题文件 `spacex-theme.css`
- 把 Header / Footer / Card / Typography 改成黑色 + 白色大字
- `<section class="slide">` 直接作为页面容器

### Step 2: 新增页面组件
- `CoverHero.astro` — 全屏背景图 + scrim + 标题
- `StatBlock.astro` — stat__num + stat__label
- `CardMatrix.astro` — cards 布局
- `GalleryGrid.astro` — 图片网格

### Step 3: 内容填充
- 用你现有的摄影/作品替换 Pexels 照片
- 每篇 post 头图使用个人图

---

## 五、Seedance 视频提示词系统

### 核心理念

每一篇 blog post 都可以有一支配套的 **Seedance 短片**（5-15秒），放在 post 的开头或穿插在文中。视频风格延续 SpaceX 视觉语言。

### 提示词模板

```yaml
# 通用 (每支视频都必须包含)
风格: Cinematic black minimalism, pure black background
色调: Desaturated, high contrast, single light source

# 按场景分
[Cover Hero — 全页背景推入]
  Camera: Slow push-in, 0.5x speed
  Duration: 8-12 seconds
  Transition: Fade from black, 1.5s hold at end
  Prompt: "[主题描述], aerial view, cinematic lighting, gradient fading to black edges, NASA documentary aesthetic, 8K"

[Stat Stack — 数字浮现]
  Camera: Static, slight breathing
  Duration: 5-8 seconds
  Transition: Numbers fade in one by one, 0.5s apart
  Prompt: "[数字] floating in deep black space, white intense glow, particles drifting, slow motion"

[Full-bleed 场景 — 产品/人物展示]
  Camera: Slow orbit, 30-degree arc
  Duration: 6-10 seconds
  Transition: Crossfade to next, 0.8s
  Prompt: "[主体描述], dramatic single-side lighting, dark background, cinematic depth of field, film grain"

[Image Grid — 矩阵展示]
  Camera: Drone-like pan across grid
  Duration: 8-12 seconds
  Transition: Hard cut on beat
  Prompt: "Grid layout, each frame showing [主题], dark cinematic, uniform lighting, slow horizontal drift"

[Closing — THANK YOU]
  Camera: Slow zoom out
  Duration: 5 seconds
  Transition: Fade to black, hold 2s
  Prompt: "Pure black, single white text 'THANK YOU' center, particles slowly disappearing, ambient glow"
```

### 使用方式

1. 写好 blog post
2. 选 1-2 个段落，匹配上面的场景类型
3. 用模板填上你的主体描述
4. 把提示词丢进 Seedance 生成
5. 视频嵌入 post（用 `<video>` 或外链）

### 实例：针对今天写的 OpenClaw 介绍

```
场景: Cover Hero
Camera: Slow push-in
Prompt: "Server rack in dark data center, blue LED lights pulsing, cables glowing faintly, 
         smoke machine atmosphere, cinematic lighting, gradient fading to black edges, 
         dark cyberpunk aesthetic, 8K slow motion"
```

---

## 六、最终交付物

| 产出 | 位置 | 格式 |
|------|------|------|
| Blog 2.0 主题 CSS | `src/styles/spacex-theme.css` | CSS |
| 新组件 (CoverHero, StatBlock, CardMatrix, GalleryGrid) | `src/components/spacex/` | Astro |
| Demo post (OpenClaw) | `src/content/posts/spacex-openclaw.mdx` | MDX |
| Seedance 提示词参考 | `seedance-prompts/` | MD |
| 2.0 预览 | `npm run dev` 本地看 | |

---

## 七、要不要做的抉择

| 选项 | 时间 | 说明 |
|------|------|------|
| **A: 轻量方案** — 加 CSS 主题文件 + 2 个组件，不动内容层 | ~2h | 现有 blog 披上 SpaceX 皮肤 |
| **B: 完整方案** — 重建首页/文章页/项目页全部视觉层 | ~1d | 全站统一 SpaceX 风格 |
| **C: 混合方案** — 首页+关于页用 SpaceX，文章页保留 Tailwind | ~4h | 折中 |

我建议先从 **A → C** 递进：
1. 先加 spacex-theme.css 皮肤文件（2h）
2. 跑通一个 demo post 配 Seedance 提示词
3. 你再决定要不要推进到全站

---

*文档版本: v1.0 | 2026-07-01*
