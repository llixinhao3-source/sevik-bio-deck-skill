# SpaceX Blog 2.0 — 内容索引

## 目录结构

```
spacex-blog-v2/
├── README.md                         ← 方案文档（你正在看）
├── INDEX.md                          ← 本文件
│
├── src/
│   ├── styles/
│   │   └── spacex-theme.css          ← CSS 主题（11169 字节）
│   │                                  可直接引入现有 Astro blog 的全局样式
│   ├── components/spacex/
│   │   ├── CoverHero.astro           ← 全屏 Hero 组件
│   │   ├── StatBlock.astro           ← 统计数据块
│   │   ├── CardMatrix.astro          ← 产品卡片矩阵
│   │   ├── SplitSection.astro        ← 左文右图布局
│   │   └── ArticleCard.astro         ← 文章卡片列表
│   └── content/posts/
│       └── spacex-openclaw-agent.mdx ← Demo post（完整 MDX）
│
├── seedance-prompts/
│   ├── README.md                     ← 提示词模板系统
│   └── openclaw-agent.md             ← OpenClaw 专用提示词组（5 支视频）
│
└── (fonts/ + css/ 从 skill 的 assets/ 借)
```

## 如何使用

### 接入现有 Astro Blog

1. 拷贝 `spacex-theme.css` 到 `src/styles/` 目录
2. 在 `BaseLayout.astro` 中引入：
   ```astro
   <link rel="stylesheet" href="/src/styles/spacex-theme.css" />
   ```
   或追加到 global.css 的 import 链
3. 拷贝 `src/components/spacex/*` 到你的组件目录
4. 拷贝字体文件 `Saira.ttf` 和 `Archivo.ttf` 到 `public/fonts/`
5. 用 SpaceS 组件替换现有页面布局

### 生成 Seedance 视频

1. 打开 `seedance-prompts/openclaw-agent.md`
2. 复制任意一段 YAML 中的 `提示词` 内容
3. 粘贴到 Seedance
4. 渲染后 `<video>` 嵌入 post

### 输出 PPTX/PDF（借用 1.0）

```bash
cp path/to/deck.html ~/Desktop/spacex-demo/deck.html
cd ~/.openclaw/workspace/skills/spacex-ppt-skill
python3 scripts/render_pptx.py ~/Desktop/spacex-demo/deck.html
```

## 当前状态

| 模块 | 状态 | 说明 |
|------|------|------|
| CSS Theme | ✅ 完成 | SpaceX 全视觉系统，响应式 |
| CoverHero | ✅ 完成 | 全屏 Hero |
| StatBlock | ✅ 完成 | 统计数据 |
| CardMatrix | ✅ 完成 | 产品卡片 |
| SplitSection | ✅ 完成 | 左文右图 |
| ArticleCard | ✅ 完成 | 文章列表 |
| Demo Post | ✅ 完成 | MDX，含组件调用 |
| Seedance Templates | ✅ 完成 | 5 种场景 + 实例提示词 |
| 1.0 PPTX 输出 | ✅ 可复用 | render_pptx.py |

## 下一步（你决定）

- [ ] 把 spacex-theme.css 正式合入 `~/Desktop/blog/`
- [ ] 首页用 CoverHero 替换现有 Hero
- [ ] 生成第一支 Seedance 视频
- [ ] 决定全站 SpaceX 化还是折中方案
