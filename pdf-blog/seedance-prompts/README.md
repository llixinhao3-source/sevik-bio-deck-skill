# Seedance 视频提示词系统 — SpaceX Blog 2.0

每篇 blog post 可以配套一支 5-15 秒 Seedance 短片。
风格延续纯黑极简 + 全出血大图 + 渐变遮罩。

## 模板结构

```yaml
场景: [Cover | Stat | Full-bleed | Grid | Closing]
相机运动: [Slow push-in | Slow orbit | Static breathing | Pan | Zoom out]
时长: [5-15] seconds
过渡: [Fade from black | Crossfade | Hard cut]
提示词: "[主体描述], dark cinematic, single light source, 
         gradient fading to black, 8K slow motion"
```

## 场景模板

### Cover Hero 封面推入
```
场景: Cover Hero
相机: Slow push-in, 0.5x speed
时长: 10 seconds
过渡: Fade from black, hold 1.5s
提示词: [你的主体], aerial view, dramatic lighting, 
         gradient fading to black edges, NASA documentary aesthetic
```

### Stat 数字浮现
```
场景: Stat Reveal
相机: Static, slight breathing
时长: 6 seconds
过渡: Numbers fade in one by one
提示词: "[数字] floating in deep black space, 
         white intense glow, particles drifting, slow motion"
```

### Full-bleed 场景展示
```
场景: Scene Showcase
相机: Slow orbit, 30-degree arc
时长: 8 seconds
过渡: Crossfade 0.8s
提示词: "[主体], dramatic single-side lighting, dark background, 
         cinematic depth of field, film grain"
```

### Grid 矩阵展示
```
场景: Grid Matrix
相机: Drone pan across grid
时长: 10 seconds
过渡: Hard cut on beat
提示词: "Grid layout of [主题], dark cinematic, 
         uniform lighting, slow horizontal drift"
```

### Closing 结束
```
场景: Closing
相机: Slow zoom out
时长: 5 seconds
过渡: Fade to black, hold 2s
提示词: "Pure black, single white text, 
         particles slowly disappearing, ambient glow"
```

## 实例：OpenClaw AI Agent

### Cover Hero
```
提示词: "Server rack in dark data center, blue LED pulsing, 
         cables glowing faintly, smoke atmosphere, 
         gradient fading to black, dark cyberpunk aesthetic, 
         8K slow motion"
```

### Stat Reveal (75+ Skills)
```
提示词: "Number 75 floating in black space, white glow, 
         particle system orbiting, slow fade, 
         cinematic minimal, 4K"
```

### Full-bleed (E-Commerce)
```
提示词: "Amazon product packaging floating in dark studio, 
         single soft key light from above, 
         deep shadows, cinematic product photography, 
         black gradient surround, 8K"
```

## 使用方式

1. 写好 blog post
2. 选 1-2 个段落匹配场景
3. 把提示词填入 Seedance
4. 生成的视频用 `<video>` 嵌入 post
