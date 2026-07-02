---
name: sevik-bio-deck
description: >-
  Generate a personal bio landing page with fullscreen video backgrounds and
  GSAP scroll-triggered animations — AI Agent engineer portfolio style. Each
  section has a background MP4 that plays on scroll with IntersectionObserver.
  Use whenever the user wants a video-based personal website, portfolio deck,
  bio page, resume page with video backgrounds, or a cinematic personal
  presentation page.
---

# sevik-bio-deck — Video Bio Landing Page

Turn personal profile info into a minimalist video-background landing page.
The output is a single self-contained HTML file with 8 fullscreen sections,
each with its own video background + GSAP fade-in animations.

## How It Works

The deck is a **single HTML file** (`index.html`) that loads 8 MP4 videos as
fullscreen backgrounds. Each section plays when scrolled into view (via
IntersectionObserver) and pauses when scrolled away. Text animations are driven
by GSAP + ScrollTrigger.

### Styles
- Pure black background, white sans-serif text, light font weight
- `scroll-snap-type: y mandatory` — each section snaps to full viewport
- Semi-transparent overlay (`rgba(0,0,0,0.25)`) ensures text readability
- Last section gets darker overlay (`0.5`) for contrast
- Typography: `clamp()` responsive sizes, uppercase wide-tracking titles
- Content fades up on scroll via `gsap.fromTo` with staggered delay

### 8 Sections
| # | Slug | Content |
|---|------|---------|
| 1 | `hero` | Name + job title (centered) |
| 2 | `whoami` | About / bio paragraph |
| 3 | `stats` | Key metrics grid (2×2) |
| 4 | `tech` | Tech stack — fullstack dev + AI/Agent |
| 5 | `infra` | Automation & infrastructure |
| 6 | `experience` | Work history timeline |
| 7 | `project1` | Featured project detail |
| 8 | `project2` | Second project with metadata grid |

## Usage

### 1. Prepare your content
Edit `assets/index.html` — swap the placeholder text (name, bio, stats,
tech list, experience, projects) with the user's real info.

**Sections you'll edit:**
- **Cover** (line ~50): name and tagline
- **Who I Am** (line ~60): bio text
- **Stats** (line ~75): 4 stat numbers + labels
- **Tech Stack** (line ~100): two columns with categories
- **Infrastructure** (line ~145): two columns
- **Experience** (line ~190): work history items
- **Projects** (line ~215 + ~245): project descriptions and metadata

### 2. Prepare your videos
You need **8 MP4 files** named `1.mp4` through `8.mp4`, each 5-15 seconds
looping. Place them in the `video/` directory next to `index.html`.

**Quick setup command:**
```bash
# Create the output directory
mkdir -p ~/Desktop/my-bio-deck/video

# Copy the index.html
cp /path/to/this-skill/assets/index.html ~/Desktop/my-bio-deck/

# Copy your 8 video files
cp /path/to/your/videos/1.mp4 ~/Desktop/my-bio-deck/video/
cp /path/to/your/videos/2.mp4 ~/Desktop/my-bio-deck/video/
# ... repeat for 3.mp4 through 8.mp4
```

### 3. (Optional) Extract poster frames from videos
For a loading placeholder before the video plays, extract the first frame:
```bash
# Requires ffmpeg
for i in $(seq 1 8); do
  ffmpeg -i ~/Desktop/my-bio-deck/video/$i.mp4 -vframes 1 \
    ~/Desktop/my-bio-deck/video/$i.jpg
done
```

### 4. Open in browser
```bash
open ~/Desktop/my-bio-deck/index.html
```

## File structure of this skill

```
sevik-bio-deck-skill/
├── SKILL.md                    # This file
├── assets/
│   └── index.html              # Template HTML (edit text, keep video paths)
└── scripts/
    └── extract_posters.sh      # Optional: ffmpeg poster-frame extraction
```

## What the user doesn't need to do
- No build step, no npm install, no server
- Just HTML + MP4 files + browser = works

## Troubleshooting

**Videos don't play on mobile:**
Many mobile browsers require user interaction before autoplay. The
IntersectionObserver handler calls `play()` — this works on most modern
browsers, but iOS Safari may need the user to tap once first.

**Videos stutter on scroll:**
Keep each MP4 under 3MB if possible. Use `ffmpeg` to compress:
```bash
ffmpeg -i input.mp4 -vf "scale=1920:-1" -c:v libx264 -crf 28 -preset fast output.mp4
```

**Scroll snapping is too aggressive:**
Remove or set `scroll-snap-type: y proximity` instead of `mandatory` on the
`<html>` element.
