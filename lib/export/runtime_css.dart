String runtimeCss({required bool editorMode}) {
  return '''
:root {
  --bg: #f5f5f7;
  --surface: #ffffff;
  --text: #1d1d1f;
  --muted: #6e6e73;
  --accent: #0071e3;
  --line: rgba(29,29,31,0.08);
  --hero-overlay: rgba(0,0,0,0.28);
  --on-hero: #f5f5f7;
  --motion: 1;
  --pad: clamp(28px, 6vw, 88px);
  --gap: clamp(20px, 3vw, 40px);
  --max: 1180px;
  --display: clamp(2.6rem, 7.4vw, 6.4rem);
  --radius: 22px;
  --font-display: -apple-system, BlinkMacSystemFont, "SF Pro Display", "Segoe UI", sans-serif;
  --font-body: -apple-system, BlinkMacSystemFont, "SF Pro Text", "Segoe UI", sans-serif;
  --measure: 60ch;
  --flow-xs: clamp(8px, .8vw, 12px);
  --flow-sm: clamp(14px, 1.4vw, 22px);
  --flow-md: clamp(22px, 2.4vw, 36px);
  --flow-lg: clamp(34px, 4vw, 64px);
  --title-size: clamp(1.95rem, 3.8vw, 3.45rem);
  --lead-size: clamp(1.02rem, 1.25vw, 1.2rem);
  --card-title-size: clamp(1.28rem, 1.72vw, 1.7rem);
  --card-body-size: clamp(.98rem, 1.04vw, 1.08rem);
  --ease: cubic-bezier(0.16, 1, 0.3, 1);
  --ease-out: cubic-bezier(0.22, 1, 0.36, 1);
}
* { box-sizing: border-box; margin: 0; padding: 0; }
html {
  color: var(--text);
  height: 100%;
  overflow-x: clip;
  overflow-y: scroll;
  touch-action: pan-y pinch-zoom;
  -webkit-overflow-scrolling: touch;
  overscroll-behavior-y: auto;
  scroll-behavior: auto;
}
body {
  color: var(--text);
  min-height: 100%;
  height: auto;
  overflow: visible;
  touch-action: pan-y pinch-zoom;
}
body {
  font-family: -apple-system, BlinkMacSystemFont, "SF Pro Display", "SF Pro Text", "Segoe UI", Helvetica, Arial, sans-serif;
  font-weight: 400;
  letter-spacing: -0.022em;
  line-height: 1.2;
  -webkit-font-smoothing: antialiased;
  text-rendering: optimizeLegibility;
  background:
    radial-gradient(90% 70% at 8% -10%, color-mix(in srgb, var(--accent) 22%, transparent), transparent 52%),
    radial-gradient(80% 60% at 110% 110%, color-mix(in srgb, var(--text) 10%, transparent), transparent 48%),
    var(--bg);
}
img, video { max-width: 100%; display: block; }
a { color: inherit; }
.ia-page {
  overflow: visible;
  min-height: 100vh;
  background: var(--bg);
  font-family: var(--font-body);
}
.ia-density-compact { --section-y: clamp(44px, 5.8vh, 68px); }
.ia-density-regular { --section-y: clamp(54px, 7.2vh, 88px); }
.ia-density-generous { --section-y: clamp(64px, 8.8vh, 108px); }
.ia-scroll-progress {
  position: fixed;
  z-index: 120;
  top: 0;
  left: 0;
  width: 100%;
  height: 3px;
  transform: scaleX(var(--scroll, 0));
  transform-origin: left center;
  background: linear-gradient(90deg, var(--accent), var(--accent-2));
  box-shadow: 0 0 18px color-mix(in srgb, var(--accent) 52%, transparent);
  pointer-events: none;
}
[data-section-id] { scroll-margin-top: 28px; }
.ia-page > section {
  position: relative;
  isolation: isolate;
  z-index: 1;
  transition: background-color .9s var(--ease);
}
.ia-focus-sections > [data-section-id] {
  opacity: var(--focus-opacity, 1);
  transform: scale(var(--focus-scale, 1));
  transition: opacity .2s linear, transform .2s linear;
}
.ia-bg-aura {
  background:
    radial-gradient(90vw 70vh at 8% 0%, color-mix(in srgb, var(--accent) 18%, transparent), transparent 58%),
    radial-gradient(80vw 80vh at 100% 72%, color-mix(in srgb, var(--accent-2) 14%, transparent), transparent 62%),
    var(--bg);
}
.ia-bg-bands {
  background:
    linear-gradient(105deg, transparent 0 18%, color-mix(in srgb, var(--accent) 7%, transparent) 18% 32%, transparent 32% 70%, color-mix(in srgb, var(--accent-2) 8%, transparent) 70% 82%, transparent 82%),
    var(--bg);
}
.ia-bg-paper {
  background:
    repeating-linear-gradient(0deg, color-mix(in srgb, var(--text) 2%, transparent) 0 1px, transparent 1px 5px),
    var(--bg);
}
.ia-bg-quiet { background: var(--bg); }
.ia-type-editorial { letter-spacing: -0.014em; }
.ia-type-editorial .ia-display, .ia-type-editorial .ia-title { font-weight: 500; letter-spacing: -0.045em; }
.ia-type-technical { letter-spacing: -0.012em; }
.ia-type-technical .ia-kicker, .ia-type-technical .ia-idx { font-family: ui-monospace, "SFMono-Regular", Menlo, monospace; }
.ia-type-humanist { letter-spacing: -0.018em; }
.ia-scale-quiet {
  --title-size: clamp(1.65rem, 3vw, 2.7rem);
  --lead-size: clamp(.96rem, 1.08vw, 1.08rem);
  --card-title-size: clamp(1.12rem, 1.4vw, 1.42rem);
  --card-body-size: clamp(.92rem, .96vw, 1rem);
}
.ia-scale-monumental {
  --title-size: clamp(2.2rem, 4.8vw, 4.35rem);
  --lead-size: clamp(1.08rem, 1.48vw, 1.34rem);
  --card-title-size: clamp(1.42rem, 2vw, 1.95rem);
  --card-body-size: clamp(1rem, 1.14vw, 1.14rem);
}
.ia-motion-precise { --ease: cubic-bezier(.2,.8,.2,1); --distance: 28px; --stagger: 70ms; }
.ia-motion-cinematic { --ease: cubic-bezier(.16,1,.3,1); --distance: 64px; --stagger: 120ms; }
.ia-motion-editorial { --ease: cubic-bezier(.22,1,.36,1); --distance: 42px; --stagger: 95ms; }
.ia-motion-organic { --ease: cubic-bezier(.34,1.2,.64,1); --distance: 38px; --stagger: 105ms; }

.ia-lead a, .ia-link, .ia-display a, .ia-title a, .ia-band a {
  position: relative;
  z-index: 2;
  color: var(--accent);
  text-decoration: none;
  font-weight: 560;
  border-bottom: 1px solid color-mix(in srgb, var(--accent) 45%, transparent);
  padding-bottom: 1px;
  pointer-events: auto;
  cursor: pointer;
}
a.ia-media {
  color: inherit;
  font-weight: inherit;
  text-decoration: none;
  border-bottom: 0;
  cursor: pointer;
}
.ia-col .ia-link { display: inline; margin-top: 0; }

.ia-kicker {
  font-size: 0.7rem;
  font-weight: 560;
  letter-spacing: 0.2em;
  text-transform: uppercase;
  color: var(--accent);
  margin-bottom: var(--flow-xs);
}
.ia-lead {
  font-size: var(--lead-size);
  line-height: 1.56;
  color: var(--muted);
  font-weight: 400;
  max-width: var(--measure);
  letter-spacing: -0.01em;
}
.ia-display {
  font-family: var(--font-display);
  font-size: var(--display);
  font-weight: 560;
  letter-spacing: -0.048em;
  line-height: 0.96;
  max-width: 14ch;
  text-wrap: balance;
}
.ia-title {
  font-family: var(--font-display);
  font-size: var(--title-size);
  font-weight: 560;
  letter-spacing: -0.038em;
  line-height: 1;
  max-width: 17ch;
  text-wrap: balance;
}
.ia-display + .ia-lead,
.ia-title + .ia-lead { margin-top: var(--flow-sm); }
.ia-lead + .ia-lead { margin-top: var(--flow-xs); }

[data-reveal] {
  opacity: 0;
  transform: translate3d(0, calc(var(--distance, 36px) * var(--motion)), 0);
  filter: blur(0);
  transition:
    opacity calc(1.05s * var(--motion)) var(--ease-out),
    transform calc(1.15s * var(--motion)) var(--ease),
    filter calc(1.05s * var(--motion)) ease,
    clip-path calc(1.25s * var(--motion)) var(--ease);
  transition-delay: calc(var(--i, 0) * var(--stagger, 95ms));
}
[data-reveal="in"] { transform: none; }
[data-reveal="left"] { transform: translate3d(calc(-48px * var(--motion)), 0, 0); }
[data-reveal="right"] { transform: translate3d(calc(48px * var(--motion)), 0, 0); }
[data-reveal="scale"] { transform: scale(0.96); }
[data-reveal="blur"] { transform: translate3d(0, calc(16px * var(--motion)), 0); }
[data-reveal="rise"] { transform: translate3d(0, calc(64px * var(--motion)), 0) scale(0.975); }
[data-reveal="rotate"] { transform: perspective(900px) rotateX(9deg) translate3d(0, 42px, 0); transform-origin: 50% 100%; }
[data-reveal="swing"] { transform: translate3d(-32px, 26px, 0) rotate(-2.5deg); transform-origin: 0 100%; }
[data-reveal="mask"] { opacity: 1; clip-path: inset(0 100% 0 0 round var(--radius)); transform: none; }
[data-reveal="mask"].in { clip-path: inset(0 0 0 0 round var(--radius)); }
[data-reveal="depth"] { transform: perspective(1000px) translate3d(0, 54px, -110px) rotateX(5deg); }
[data-reveal="fold"] { transform: perspective(900px) rotateY(-12deg) translate3d(-28px, 0, 0); transform-origin: 0 50%; }
[data-reveal="wipe"] { opacity: 1; clip-path: inset(100% 0 0 0 round var(--radius)); transform: scale(1.025); }
[data-reveal="wipe"].in { clip-path: inset(0 0 0 0 round var(--radius)); transform: none; }
[data-reveal="clip"] {
  opacity: 1;
  transform: scale(1.06);
  clip-path: inset(10% 8%);
  filter: saturate(0.86);
}
[data-reveal="none"] { opacity: 1; transform: none; filter: none; clip-path: none; }
[data-reveal].in { opacity: 1; transform: none; filter: none; clip-path: inset(0); }
[data-reveal="words"] { opacity: 1; transform: none; }
[data-reveal="words"] .ia-w {
  display: inline-block;
  opacity: 0;
  transform: translate3d(0, 0.62em, 0);
  transition:
    opacity 0.85s var(--ease-out),
    transform 0.85s var(--ease);
  transition-delay: calc(var(--i) * 46ms);
}
[data-reveal="words"].in .ia-w { opacity: 1; transform: none; filter: none; }

.ia-hero {
  min-height: 100vh;
  min-height: 100dvh;
  position: relative;
  display: flex;
  align-items: flex-end;
  padding: calc(var(--pad) * 1.15) var(--pad) calc(var(--pad) * 1.25);
  overflow: hidden;
  color: var(--on-hero);
}
.ia-hero-field {
  position: absolute;
  inset: 0;
  background:
    radial-gradient(90% 80% at 12% 0%, color-mix(in srgb, var(--accent) 70%, transparent), transparent 56%),
    radial-gradient(80% 70% at 100% 90%, color-mix(in srgb, var(--accent) 32%, #000), transparent 52%),
    linear-gradient(165deg, var(--text) 0%, color-mix(in srgb, var(--accent) 42%, var(--text)) 100%);
}
.ia-mood-glacier .ia-hero-field {
  background:
    radial-gradient(85% 75% at 18% 0%, color-mix(in srgb, var(--accent) 88%, white) 0%, transparent 58%),
    radial-gradient(62% 58% at 88% 82%, color-mix(in srgb, var(--accent-2) 72%, transparent), transparent 68%),
    linear-gradient(155deg, color-mix(in srgb, var(--accent-2) 88%, #00151d) 0%, var(--accent-2) 54%, color-mix(in srgb, var(--accent) 36%, var(--accent-2)) 100%);
}
.ia-mood-ink .ia-hero-field {
  background:
    radial-gradient(90% 70% at 85% 0%, color-mix(in srgb, var(--accent) 72%, #ff7a72) 0%, transparent 54%),
    radial-gradient(70% 62% at 12% 88%, color-mix(in srgb, var(--accent-2) 78%, #210005), transparent 64%),
    linear-gradient(118deg, color-mix(in srgb, var(--accent-2) 82%, #240006) 0%, var(--accent-2) 38%, var(--accent) 74%, color-mix(in srgb, var(--accent-2) 90%, #190004) 100%);
}
.ia-hero-field::after {
  content: "";
  position: absolute;
  inset: -14%;
  background:
    conic-gradient(from 210deg at 52% 48%, transparent, color-mix(in srgb, var(--accent) 15%, transparent), transparent 38%),
    radial-gradient(circle at 50% 50%, color-mix(in srgb, var(--accent-2) 14%, transparent), transparent 52%);
  mix-blend-mode: screen;
  animation: ia-aura calc(24s * var(--motion)) ease-in-out infinite alternate;
}
.ia-hero-media {
  position: absolute;
  inset: 0;
  z-index: 0;
  background: var(--text);
  transform: translate3d(0, calc(var(--par, 0) * 1px), 0);
}
.ia-hero-media img, .ia-hero-media .ia-ph {
  width: 100%;
  height: 100%;
  object-fit: cover;
  object-position: center;
  image-rendering: auto;
}
.ia-ken-slow img { animation: ia-ken calc(32s * var(--motion)) ease-in-out infinite alternate; }
.ia-ken-brisk img { animation: ia-ken calc(16s * var(--motion)) ease-in-out infinite alternate; }
.ia-ken-off img { animation: none; }
.ia-hero-shade {
  position: absolute;
  inset: 0;
  z-index: 1;
  background:
    linear-gradient(180deg, rgba(0,0,0,0.08) 0%, rgba(0,0,0,0.18) 42%, var(--hero-overlay) 100%);
}
.ia-hero-mark {
  display: block;
  width: auto;
  height: auto;
  max-width: min(520px, 82vw);
  max-height: min(32vh, 240px);
  object-fit: contain;
  object-position: left bottom;
  margin: 0 0 22px;
  mix-blend-mode: screen;
  filter: drop-shadow(0 8px 28px rgba(0,0,0,0.2));
}
.ia-hero-copy {
  position: relative;
  z-index: 3;
  width: min(760px, 92vw);
  max-width: 92vw;
  transform: translate3d(0, calc(var(--hero-out, 0) * 36px), 0);
  opacity: calc(1 - var(--hero-out, 0) * 1.15);
}
.ia-hero .ia-kicker { color: color-mix(in srgb, var(--on-hero) 78%, var(--accent)); }
.ia-hero .ia-lead { color: color-mix(in srgb, var(--on-hero) 80%, transparent); max-width: 32em; }
.ia-hero .ia-lead .ia-link { color: var(--on-hero); border-bottom-color: color-mix(in srgb, var(--on-hero) 55%, transparent); }

.ia-section { position: relative; z-index: 2; padding: var(--section-y, clamp(62px, 8.5vh, 104px)) var(--pad); }
.ia-inner { position: relative; z-index: 2; max-width: var(--max); margin: 0 auto; }
.ia-kicker, .ia-display, .ia-title, .ia-lead, .ia-stat-value, .ia-stat-label, .ia-cap {
  position: relative;
  z-index: 2;
}
.ia-height-compact .ia-section { padding-block: clamp(38px, 5vh, 62px); }
.ia-height-compact .ia-statement { min-height: clamp(190px, 26vh, 280px); }
.ia-height-compact .ia-hero { min-height: 54vh; min-height: 54dvh; }
.ia-height-compact .ia-bleed { min-height: 58vh; min-height: 58dvh; }
.ia-height-screen .ia-section {
  display: flex;
  align-items: center;
  min-height: 100vh;
  min-height: 100dvh;
}
.ia-height-screen .ia-section > .ia-inner { width: 100%; }
.ia-statement { min-height: clamp(390px, 58vh, 610px); display: flex; align-items: center; }
.ia-statement .ia-display { max-width: 15ch; }
.ia-v-minimal .ia-hero { min-height: 72vh; color: var(--text); }
.ia-v-minimal .ia-hero-field { background: linear-gradient(180deg, var(--bg), color-mix(in srgb, var(--accent) 8%, var(--bg))); }
.ia-v-minimal .ia-hero-mark { display: none; }
.ia-v-minimal .ia-hero .ia-kicker, .ia-v-minimal .ia-hero .ia-lead { color: var(--muted); }
.ia-v-product .ia-hero { align-items: center; }
.ia-v-product .ia-hero-copy { width: min(680px, 92vw); max-width: 92vw; text-align: center; margin-inline: auto; }
.ia-v-product .ia-hero-mark { margin-inline: auto; }
.ia-v-photo .ia-hero { align-items: center; }

.ia-split {
  display: grid;
  grid-template-columns: minmax(0, 0.9fr) minmax(0, 1.1fr);
  gap: clamp(28px, 5vw, 72px);
  align-items: center;
}
.ia-split.is-flip { grid-template-columns: minmax(0, 1.1fr) minmax(0, 0.9fr); }
.ia-split.is-flip .ia-split-copy { order: 2; }
.ia-v-asymmetric .ia-split { grid-template-columns: minmax(0, 0.68fr) minmax(0, 1.32fr); }
.ia-v-asymmetric .ia-split.is-flip { grid-template-columns: minmax(0, 1.32fr) minmax(0, 0.68fr); }
.ia-v-product .ia-split-copy { text-align: center; }
.ia-v-product .ia-split-copy .ia-lead { margin-inline: auto; }
.ia-v-bold .ia-split { min-height: 82vh; }
.ia-v-bold .ia-split-copy .ia-title { font-size: clamp(2.8rem, 6vw, 5.8rem); }
.ia-v-editorial .ia-split { align-items: start; }

.ia-media, .ia-sticky-card, .ia-tile {
  border-radius: var(--radius);
  overflow: hidden;
  background: color-mix(in srgb, var(--surface) 86%, var(--text));
  isolation: isolate;
}
.ia-media { box-shadow: 0 22px 52px rgba(0,0,0,0.08); }
.ia-media,
.ia-sticky-card,
.ia-tile {
  transition:
    transform 1.1s var(--ease),
    box-shadow 1.1s var(--ease),
    filter 1.1s var(--ease);
}
.ia-media-float .ia-media.in,
.ia-media-float .ia-tile.in,
.ia-media-float .ia-sticky-item.in .ia-sticky-card {
  animation: ia-float calc(7s * var(--motion)) ease-in-out infinite alternate;
  animation-play-state: paused;
}
.ia-media-drift .ia-media img,
.ia-media-drift .ia-tile img,
.ia-media-drift .ia-sticky-card img {
  animation: ia-drift calc(13s * var(--motion)) var(--ease) infinite alternate;
  animation-play-state: paused;
}
.ia-media-drift .ia-logo img {
  animation: ia-drift calc(13s * var(--motion)) var(--ease) infinite alternate;
  animation-play-state: paused;
}
.ia-media-pulse .ia-media,
.ia-media-pulse .ia-sticky-card,
.ia-media-pulse .ia-tile {
  animation: ia-pulse calc(5s * var(--motion)) ease-in-out infinite alternate;
  animation-play-state: paused;
}
.ia-media-pulse .ia-logo {
  animation: ia-pulse calc(5s * var(--motion)) ease-in-out infinite alternate;
  animation-play-state: paused;
}
.ia-media-breathe img {
  animation: ia-breathe calc(9s * var(--motion)) var(--ease) infinite alternate;
  animation-play-state: paused;
}
.ia-media-pan img {
  animation: ia-pan calc(14s * var(--motion)) var(--ease) infinite alternate;
  animation-play-state: paused;
}
.ia-media-focus img {
  transform: scale(var(--media-zoom, 1.02));
  transition: transform .2s linear;
}
.ia-media-glide img {
  transform:
    translate3d(0, var(--media-lift, 12px), 0)
    scale(1.035);
  transition: transform .18s linear;
}
.ia-media-roll img {
  transform: rotate(var(--roll-angle, -7deg)) scale(1.04);
  transition: transform .18s linear;
}
.ia-media-spin img {
  animation: ia-spin calc(36s * var(--motion)) linear infinite;
  animation-play-state: paused;
}
.ia-media-sheen .ia-media,
.ia-media-sheen .ia-sticky-card,
.ia-media-sheen .ia-tile {
  position: relative;
}
.ia-media-sheen .ia-media::after,
.ia-media-sheen .ia-sticky-card::after,
.ia-media-sheen .ia-tile::after {
  content: "";
  position: absolute;
  z-index: 3;
  inset: -30%;
  pointer-events: none;
  background: linear-gradient(112deg, transparent 34%, rgba(255,255,255,.38) 48%, transparent 62%);
  transform: translateX(-85%);
  animation: ia-sheen calc(6.8s * var(--motion)) ease-in-out infinite;
  animation-play-state: paused;
  mix-blend-mode: soft-light;
}
.ia-media-tilt .ia-media,
.ia-media-tilt .ia-sticky-card,
.ia-media-tilt .ia-tile {
  transform:
    perspective(1100px)
    rotateX(calc(var(--tilt-y, 0) * -1deg))
    rotateY(calc(var(--tilt-x, 0) * 1deg))
    translateZ(0);
}
.ia-transition-glow::before,
.ia-transition-sweep::before {
  content: "";
  position: absolute;
  z-index: 0;
  inset: 0;
  pointer-events: none;
}
.ia-transition-glow::before {
  background: radial-gradient(56vw 52vh at 50% 50%, color-mix(in srgb, var(--accent) 13%, transparent), transparent 70%);
}
.ia-transition-sweep::before {
  background: linear-gradient(118deg, transparent 30%, color-mix(in srgb, var(--accent-2) 9%, transparent) 48%, transparent 66%);
  background-size: 220% 100%;
  animation: ia-sweep calc(13s * var(--motion)) linear infinite;
  animation-play-state: paused;
}
.ia-transition-ripple::before,
.ia-transition-curtain::before,
.ia-transition-spotlight::before,
.ia-transition-prism::before,
.ia-transition-tread::before,
.ia-transition-cycle::before,
.ia-transition-cycle::after {
  content: "";
  position: absolute;
  z-index: 0;
  inset: 0;
  pointer-events: none;
}
.ia-transition-ripple::before {
  background:
    radial-gradient(circle at 50% 50%, color-mix(in srgb, var(--accent) 16%, transparent), transparent 18%),
    radial-gradient(circle at 50% 50%, transparent 0 24%, color-mix(in srgb, var(--accent-2) 8%, transparent) 25%, transparent 48%);
  transform: scale(var(--section-scale, .9));
  opacity: var(--section-opacity, .35);
}
.ia-transition-curtain::before {
  background:
    linear-gradient(100deg, transparent 0 42%, color-mix(in srgb, var(--accent) 10%, transparent) 50%, transparent 58% 100%);
  background-size: 240% 100%;
  background-position: var(--section-shift, 100%) 0;
}
.ia-transition-spotlight::before {
  background:
    radial-gradient(
      42vw 54vh at var(--spot-x, 18%) 48%,
      color-mix(in srgb, var(--accent) 16%, transparent),
      transparent 72%
    );
  opacity: var(--section-opacity, .4);
}
.ia-transition-prism::before {
  inset: -22%;
  background:
    conic-gradient(
      from var(--prism-angle, -10deg) at 50% 50%,
      transparent 0 22%,
      color-mix(in srgb, var(--accent) 11%, transparent) 31%,
      transparent 42% 70%,
      color-mix(in srgb, var(--accent-2) 9%, transparent) 82%,
      transparent 92%
    );
  opacity: var(--prism-opacity, .28);
  transform: scale(var(--section-scale, .94));
}
.ia-transition-tread::before {
  inset: -8% -12%;
  background:
    repeating-linear-gradient(
      112deg,
      transparent 0 24px,
      color-mix(in srgb, var(--accent) 8%, transparent) 24px 32px,
      transparent 32px 54px,
      color-mix(in srgb, var(--accent-2) 6%, transparent) 54px 62px
    );
  background-position: var(--section-shift, 100%) 0;
  mask-image: linear-gradient(90deg, transparent, #000 18% 82%, transparent);
  -webkit-mask-image: linear-gradient(90deg, transparent, #000 18% 82%, transparent);
  opacity: var(--tread-opacity, .32);
}
.ia-transition-cycle::before,
.ia-transition-cycle::after {
  left: auto;
  right: -6vw;
  top: 14%;
  width: min(28vw, 320px);
  aspect-ratio: 1;
  border-radius: 50%;
  border: 18px solid transparent;
  background:
    repeating-conic-gradient(
      from 0deg,
      color-mix(in srgb, var(--accent) 22%, transparent) 0 6deg,
      transparent 6deg 14deg
    );
  mask-image: radial-gradient(circle, transparent 58%, #000 60% 78%, transparent 80%);
  -webkit-mask-image: radial-gradient(circle, transparent 58%, #000 60% 78%, transparent 80%);
  opacity: .28;
  animation: ia-spin 36s linear infinite;
  animation-play-state: paused;
}
.ia-transition-cycle::after {
  right: -2vw;
  top: 22%;
  width: min(28vw, 340px);
  border-width: 10px;
  opacity: .2;
  animation-duration: 52s;
  animation-direction: reverse;
}
.ia-transition-cycle.ia-live::before,
.ia-transition-cycle.ia-live::after {
  animation-play-state: running;
}
.ia-media-float.ia-live .ia-media,
.ia-media-float.ia-live .ia-tile,
.ia-media-float.ia-live .ia-sticky-item.in .ia-sticky-card,
.ia-media-drift.ia-live img,
.ia-media-breathe.ia-live img,
.ia-media-pan.ia-live img,
.ia-media-spin.ia-live img,
.ia-media-pulse.ia-live .ia-media,
.ia-media-pulse.ia-live .ia-sticky-card,
.ia-media-pulse.ia-live .ia-tile,
.ia-media-pulse.ia-live .ia-logo,
.ia-transition-sweep.ia-live::before {
  animation-play-state: running;
}
.ia-media-sheen.ia-live .ia-media::after,
.ia-media-sheen.ia-live .ia-sticky-card::after,
.ia-media-sheen.ia-live .ia-tile::after {
  animation-play-state: running;
}
.ia-transition-glow > *,
.ia-transition-sweep > *,
.ia-transition-ripple > *,
.ia-transition-curtain > *,
.ia-transition-spotlight > *,
.ia-transition-prism > *,
.ia-transition-tread > *,
.ia-transition-cycle > * { position: relative; z-index: 1; }

.ia-has-bridge { z-index: 1; }
.ia-bridge {
  --bridge-x: 0%;
  position: absolute;
  z-index: 1;
  bottom: 8px;
  display: flex;
  align-items: center;
  gap: 14px;
  pointer-events: none;
  transform:
    translate3d(var(--bridge-x), 0, 0)
    scale(var(--bridge-scale, 1));
  transform-origin: center;
  filter: drop-shadow(0 22px 32px rgba(0,0,0,.16));
}
.ia-bridge-left { left: max(var(--pad), calc((100vw - var(--max)) / 2)); }
.ia-bridge-center { --bridge-x: -50%; left: 50%; }
.ia-bridge-right { right: max(var(--pad), calc((100vw - var(--max)) / 2)); }
.ia-bridge-label {
  max-width: min(22ch, 40vw);
  font: 650 .68rem/1.25 var(--font-body);
  letter-spacing: .14em;
  text-transform: uppercase;
  white-space: normal;
}
.ia-bridge-orbit .ia-bridge-visual {
  position: relative;
  display: block;
  width: 96px;
  aspect-ratio: 1;
  border-radius: 50%;
  border: 1px solid color-mix(in srgb, var(--accent) 58%, transparent);
  background:
    radial-gradient(circle at 35% 32%, color-mix(in srgb, var(--accent) 82%, white) 0 7%, transparent 8%),
    radial-gradient(circle, color-mix(in srgb, var(--accent-2) 30%, var(--surface)), var(--surface));
}
.ia-bridge-orbit .ia-bridge-visual::after {
  content: "";
  position: absolute;
  inset: -12px;
  border: 1px dashed color-mix(in srgb, var(--accent-2) 42%, transparent);
  border-radius: 50%;
  animation: ia-orbit 18s linear infinite;
}
.ia-bridge-ring .ia-bridge-visual {
  position: relative;
  display: block;
  width: clamp(84px, 9vw, 124px);
  aspect-ratio: 1;
  border-radius: 50%;
  background:
    radial-gradient(
      circle,
      transparent 0 31%,
      color-mix(in srgb, var(--text) 84%, #000) 32% 51%,
      transparent 52%
    ),
    repeating-conic-gradient(
      from 4deg,
      color-mix(in srgb, var(--text) 82%, #000) 0 8deg,
      color-mix(in srgb, var(--surface) 34%, #000) 8deg 13deg
    );
  box-shadow:
    0 18px 34px rgba(0,0,0,.22),
    inset 0 0 0 2px color-mix(in srgb, var(--accent) 42%, transparent);
  mask-image: radial-gradient(circle, transparent 0 30%, #000 32% 53%, transparent 55%);
  -webkit-mask-image: radial-gradient(circle, transparent 0 30%, #000 32% 53%, transparent 55%);
  animation: ia-spin 22s linear infinite;
}
.ia-bridge-ring .ia-bridge-visual::after {
  content: "";
  position: absolute;
  inset: 21%;
  border-radius: 50%;
  border: 2px solid color-mix(in srgb, var(--accent) 66%, transparent);
  box-shadow: 0 0 24px color-mix(in srgb, var(--accent) 30%, transparent);
}
.ia-bridge-beam { width: min(64vw, 760px); }
.ia-bridge-beam .ia-bridge-visual {
  display: block;
  flex: 1;
  height: 2px;
  background: linear-gradient(90deg, transparent, var(--accent), var(--accent-2), transparent);
  box-shadow: 0 0 22px color-mix(in srgb, var(--accent) 70%, transparent);
}
.ia-bridge-word {
  color: color-mix(in srgb, var(--accent) 74%, var(--text));
  mix-blend-mode: multiply;
}
.ia-bridge-word .ia-bridge-visual {
  width: 42px;
  height: 1px;
  background: currentColor;
}
.ia-bridge-word .ia-bridge-label {
  font-family: var(--font-display);
  font-size: clamp(1.4rem, 3.6vw, 3.4rem);
  letter-spacing: -.045em;
  text-transform: none;
}
.ia-bridge-card {
  padding: 15px 20px;
  color: var(--text);
  border: 1px solid color-mix(in srgb, var(--accent) 24%, transparent);
  border-radius: calc(var(--radius) * .72);
  background: color-mix(in srgb, var(--surface) 88%, transparent);
  backdrop-filter: blur(14px) saturate(1.15);
  -webkit-backdrop-filter: blur(14px) saturate(1.15);
}
.ia-bridge-card .ia-bridge-visual {
  width: 9px;
  aspect-ratio: 1;
  border-radius: 50%;
  background: var(--accent);
  box-shadow: 0 0 18px var(--accent);
}
.ia-bridge-media {
  padding: 10px;
  border-radius: calc(var(--radius) * .8);
  background: color-mix(in srgb, var(--surface) 90%, transparent);
  border: 1px solid color-mix(in srgb, var(--accent) 20%, transparent);
  backdrop-filter: blur(12px);
  -webkit-backdrop-filter: blur(12px);
}
.ia-bridge-media .ia-bridge-visual {
  display: block;
  width: clamp(130px, 20vw, 260px);
  max-height: 190px;
}
.ia-bridge-media img {
  width: 100%;
  max-height: 170px;
  object-fit: contain;
  border-radius: calc(var(--radius) * .5);
}
.ia-live .ia-bridge-orbit .ia-bridge-visual,
.ia-live .ia-bridge-card,
.ia-live .ia-bridge-media {
  animation: ia-bridge-float 5.8s ease-in-out infinite alternate;
}
.ia-current .ia-media.in,
.ia-current .ia-sticky-card,
.ia-current .ia-tile.in {
  filter: saturate(1.04);
}
.ia-media img, .ia-media .ia-ph,
.ia-sticky-card img, .ia-sticky-card .ia-ph,
.ia-tile img, .ia-tile .ia-ph {
  width: 100%;
  height: auto;
  object-fit: contain;
  object-position: center;
  vertical-align: middle;
}

.ia-frame-auto img, .ia-frame-auto .ia-ph {
  width: 100%;
  height: auto;
  max-height: min(70vh, 760px);
  object-fit: contain;
}
.ia-frame-photo {
  aspect-ratio: 4 / 5;
}
.ia-frame-photo img, .ia-frame-photo .ia-ph {
  width: 100%;
  height: 100%;
  object-fit: cover;
}
.ia-frame-wide { aspect-ratio: 16 / 9; }
.ia-frame-wide img, .ia-frame-wide .ia-ph {
  width: 100%;
  height: 100%;
  object-fit: cover;
}
.ia-frame-tall { aspect-ratio: 3 / 4; }
.ia-frame-tall img, .ia-frame-tall .ia-ph {
  width: 100%;
  height: 100%;
  object-fit: contain;
  background: var(--surface);
}
.ia-frame-screen {
  aspect-ratio: unset;
  padding: clamp(12px, 1.8vw, 22px);
  background: color-mix(in srgb, var(--text) 6%, var(--surface));
}
.ia-frame-screen img, .ia-frame-screen .ia-ph {
  width: 100%;
  height: auto;
  max-height: min(64vh, 700px);
  object-fit: contain;
  border-radius: calc(var(--radius) - 10px);
  background: var(--surface);
}
.ia-frame-logo {
  aspect-ratio: unset;
  background: transparent;
  box-shadow: none;
  border-radius: 0;
  overflow: visible;
}
.ia-frame-logo img {
  width: auto;
  max-width: 100%;
  height: auto;
  max-height: 72px;
  object-fit: contain;
}

.ia-sticky {
  display: grid;
  grid-template-columns: minmax(0, 0.86fr) minmax(0, 1.14fr);
  gap: clamp(28px, 4.5vw, 68px);
  align-items: start;
}
.ia-sticky-copy {
  position: sticky;
  top: 18vh;
  padding-bottom: 6vh;
}
.ia-sticky-media {
  display: grid;
  gap: clamp(32px, 6vh, 68px);
  padding: 1vh 0 5vh;
}
.ia-sticky-card { box-shadow: 0 36px 80px rgba(0,0,0,0.14); }
.ia-sticky-item { position: relative; }
.ia-chapter-cap {
  display: grid;
  grid-template-columns: auto 1fr;
  gap: 16px;
  align-items: start;
  max-width: none;
  padding: 18px 4px 0;
  border-top: 1px solid var(--line);
}
.ia-chapter-cap strong {
  display: block;
  color: var(--text);
  font-size: clamp(1rem, 1.5vw, 1.25rem);
  line-height: 1.15;
}
.ia-chapter-cap p { margin-top: 7px; line-height: 1.45; }
.ia-chapter-n {
  color: var(--accent);
  font: 600 .68rem/1 ui-monospace, "SFMono-Regular", Menlo, monospace;
  letter-spacing: .1em;
  padding-top: 4px;
}
.ia-v-chapters .ia-sticky-media { gap: clamp(38px, 6vh, 68px); padding-top: 0; }
.ia-v-chapters .ia-sticky-item {
  display: grid;
  grid-template-columns: minmax(0, 1.05fr) minmax(170px, .72fr);
  gap: clamp(18px, 2.6vw, 34px);
  align-items: center;
  max-width: 760px;
}
.ia-v-chapters .ia-sticky-card {
  display: flex;
  align-items: center;
  justify-content: center;
  max-height: 46vh;
  padding: clamp(10px, 1.5vw, 18px);
}
.ia-v-chapters .ia-frame-tall { aspect-ratio: auto; }
.ia-v-chapters .ia-frame-tall img {
  width: auto;
  max-width: 100%;
  height: auto;
  max-height: calc(46vh - 36px);
}
.ia-v-chapters .ia-chapter-cap {
  margin: 0;
  padding: 0 0 0 clamp(14px, 1.8vw, 24px);
  border-top: 0;
  border-left: 1px solid var(--line);
}
.ia-v-timeline .ia-sticky-media { gap: 8vh; border-left: 1px solid var(--line); padding-left: 28px; }
.ia-v-product .ia-sticky-card { background: transparent; box-shadow: none; }
.ia-cap {
  margin-top: 16px;
  color: var(--muted);
  font-size: 0.88rem;
  letter-spacing: -0.01em;
  max-width: 36em;
}

.ia-gallery-head { margin-bottom: var(--flow-lg); }
.ia-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: clamp(14px, 1.8vw, 24px);
  align-items: start;
}
.ia-film { display: flex; gap: 18px; overflow-x: auto; scroll-snap-type: x mandatory; padding-bottom: 8px; }
.ia-film .ia-tile { flex: 0 0 min(70vw, 400px); scroll-snap-align: start; }
.ia-v-showcase .ia-grid { grid-template-columns: 1.4fr 0.8fr; }
.ia-v-showcase .ia-grid .ia-tile:first-child { grid-row: span 2; }
.ia-v-compare .ia-grid { grid-template-columns: 1fr 1fr; }
.ia-v-mosaic .ia-grid .ia-tile:nth-child(3n + 1) { transform: translateY(4vh); }
.ia-v-film .ia-film { padding-inline: max(var(--pad), calc((100vw - var(--max)) / 2)); margin-inline: calc(var(--pad) * -1); }

.ia-stats {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(190px, 1fr));
  gap: clamp(10px, 1.4vw, 18px);
  padding: var(--flow-md) 0;
}
.ia-stats > div {
  min-height: clamp(150px, 18vw, 210px);
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  padding: clamp(20px, 2.8vw, 34px);
  border: 1px solid color-mix(in srgb, currentColor 12%, transparent);
  border-top: 3px solid var(--accent);
  border-radius: calc(var(--radius) * .72);
  background: color-mix(in srgb, currentColor 4%, transparent);
}
.ia-stat-value {
  font-size: clamp(3rem, 6vw, 5.4rem);
  font-weight: 560;
  letter-spacing: -0.055em;
  line-height: 0.88;
}
.ia-stat-label {
  max-width: 20em;
  margin-top: 24px;
  color: color-mix(in srgb, currentColor 68%, transparent);
  font-size: clamp(.94rem, 1.08vw, 1.05rem);
  line-height: 1.4;
}

.ia-quote { max-width: 17em; }
.ia-quote blockquote {
  font-size: clamp(1.7rem, 3.4vw, 2.85rem);
  font-weight: 500;
  letter-spacing: -0.032em;
  line-height: 1.18;
}
.ia-quote blockquote::before {
  content: "“";
  display: block;
  color: var(--accent);
  font-size: 0.72em;
  line-height: 0.6;
  margin-bottom: 0.28em;
}
.ia-cite { margin-top: 28px; color: var(--muted); font-size: 0.92rem; }

.ia-logos {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  justify-content: center;
  gap: 28px 52px;
}
.ia-logo {
  min-height: 0;
  height: 56px;
  width: auto;
  max-width: 168px;
  border: 0;
  background: none;
  border-radius: 0;
  padding: 0;
  display: flex;
  align-items: center;
  justify-content: center;
  color: var(--muted);
  font-size: 0.92rem;
  letter-spacing: -0.02em;
}
.ia-logo img {
  max-height: 52px;
  max-width: 160px;
  width: auto;
  height: auto;
  object-fit: contain;
  filter: grayscale(0.35) contrast(0.96);
  opacity: 0.88;
}

.ia-cta {
  text-align: left;
  padding: clamp(76px, 12vh, 132px) var(--pad);
}
.ia-v-contact .ia-cta { border-top: 1px solid var(--line); }
.ia-v-brand .ia-cta { text-align: center; }
.ia-v-brand .ia-cta .ia-lead { margin-inline: auto; }
.ia-v-manifesto .ia-cta .ia-display { max-width: 12ch; }
.ia-tone-invert .ia-cta .ia-btn,
.ia-tone-invert .ia-hero-cta { border-bottom-color: color-mix(in srgb, var(--bg) 50%, transparent); }

.ia-ph {
  width: 100%;
  height: 100%;
  min-height: 180px;
  background:
    radial-gradient(120% 90% at 20% 10%, color-mix(in srgb, var(--accent) 22%, transparent), transparent 46%),
    linear-gradient(160deg, var(--surface), color-mix(in srgb, var(--accent) 12%, var(--bg)));
}

.ia-tone-invert {
  background:
    linear-gradient(180deg, transparent 0%, var(--text) 9%, var(--text) 91%, transparent 100%);
  color: var(--bg);
}
.ia-tone-invert .ia-lead, .ia-tone-invert .ia-cap, .ia-tone-invert .ia-cite { color: color-mix(in srgb, var(--bg) 70%, transparent); }
.ia-tone-invert .ia-kicker { color: color-mix(in srgb, var(--accent) 70%, var(--bg)); }
.ia-tone-invert .ia-frame-screen { background: color-mix(in srgb, var(--bg) 8%, var(--text)); }
.ia-tone-wash {
  background:
    linear-gradient(180deg, transparent, color-mix(in srgb, var(--accent) 8%, var(--bg)) 14% 86%, transparent);
}
.ia-align-center { text-align: center; }
.ia-align-center .ia-lead, .ia-align-center .ia-quote, .ia-align-center .ia-hero-copy { margin-inline: auto; }
.ia-align-center .ia-cols { text-align: left; }
.ia-width-narrow .ia-inner { max-width: 700px; }
.ia-width-wide .ia-inner { max-width: 1320px; }
.ia-place-center .ia-hero { align-items: center; }
.ia-place-start .ia-hero { align-items: flex-start; padding-top: 18vh; }
.ia-fit-contain .ia-hero-media img,
.ia-fit-contain .ia-bleed-media img {
  object-fit: contain;
  background: #0a0a0a;
}

.ia-bleed { position: relative; min-height: 82vh; min-height: 82dvh; overflow: hidden; }
.ia-bleed-media { position: absolute; inset: -6%; }
.ia-bleed-media img, .ia-bleed-media .ia-ph {
  width: 100%;
  height: 100%;
  object-fit: cover;
  object-position: center;
}
.ia-bleed { isolation: isolate; }
.ia-bleed-cap {
  position: absolute;
  left: var(--pad);
  right: var(--pad);
  bottom: var(--pad);
  z-index: 4;
  max-width: min(42rem, calc(100% - (var(--pad) * 2)));
  color: var(--on-hero);
  font-size: 0.86rem;
  letter-spacing: 0.04em;
  text-shadow: 0 1px 12px rgba(0,0,0,.55);
}

.ia-cols {
  display: grid;
  gap: clamp(24px, 3.2vw, 44px) clamp(20px, 2.8vw, 38px);
}
.ia-cols[data-n="1"] { grid-template-columns: 1fr; }
.ia-cols[data-n="2"] { grid-template-columns: 1fr 1fr; }
.ia-cols[data-n="3"] { grid-template-columns: 1fr 1fr 1fr; }
.ia-cols[data-n="4"] { grid-template-columns: 1fr 1fr; }
.ia-cols[data-n="5"],
.ia-cols[data-n="6"] { grid-template-columns: repeat(3, 1fr); }
.ia-col { padding-top: 18px; border-top: 1px solid var(--line); }
.ia-idx {
  display: block;
  font-size: 0.68rem;
  letter-spacing: 0.16em;
  text-transform: uppercase;
  color: var(--accent);
  margin-bottom: 14px;
}
.ia-cols .ia-title { font-size: var(--card-title-size); margin-bottom: 10px; letter-spacing: -0.03em; }
.ia-cols .ia-lead { font-size: var(--card-body-size); line-height: 1.5; }
.ia-cols .ia-title + .ia-lead { margin-top: 0; }

.ia-rule {
  display: flex;
  align-items: center;
  gap: 18px;
  padding: clamp(28px, 7vh, 64px) var(--pad);
}
.ia-rule span { flex: 1; height: 1px; background: var(--line); }
.ia-rule em { font-style: normal; letter-spacing: 0.16em; text-transform: uppercase; font-size: 0.68rem; color: var(--muted); }

.ia-band {
  display: flex;
  align-items: center;
  gap: clamp(18px, 3vw, 36px);
  padding: clamp(22px, 4vh, 36px) var(--pad);
  border-top: 1px solid var(--line);
  border-bottom: 1px solid var(--line);
}
.ia-band-media {
  flex: 0 0 auto;
  width: min(240px, 36vw);
  aspect-ratio: unset;
  background: none;
  border-radius: 0;
  overflow: visible;
}
.ia-band-media img, .ia-band-media .ia-ph {
  width: 100%;
  height: auto;
  max-height: 44px;
  object-fit: contain;
  object-position: left center;
}
.ia-band p { font-size: clamp(1.02rem, 1.6vw, 1.2rem); max-width: 38em; letter-spacing: -0.02em; }
.ia-align-center .ia-band { justify-content: center; text-align: left; }

.ia-mood-glacier .ia-kicker { letter-spacing: 0.24em; }
.ia-mood-glacier .ia-display,
.ia-mood-glacier .ia-title {
  font-weight: 620;
  letter-spacing: -.04em;
  line-height: .98;
}
.ia-mood-glacier > section:not(:first-child):not(.ia-tone-invert):not(.ia-tone-wash) {
  background:
    radial-gradient(72vw 58vh at -12% 18%, color-mix(in srgb, var(--accent) 11%, transparent), transparent 64%),
    radial-gradient(62vw 52vh at 112% 82%, color-mix(in srgb, var(--accent-2) 8%, transparent), transparent 66%),
    linear-gradient(180deg, transparent 0%, color-mix(in srgb, var(--surface) 28%, transparent) 48%, transparent 100%);
}
.ia-mood-glacier > section:nth-child(3n):not(.ia-tone-invert) {
  background:
    linear-gradient(128deg, color-mix(in srgb, var(--accent) 10%, transparent), transparent 38%),
    linear-gradient(180deg, transparent, color-mix(in srgb, var(--accent-2) 5%, transparent) 48%, transparent);
}
.ia-mood-glacier .ia-tone-wash {
  background:
    radial-gradient(70% 100% at 92% 20%, color-mix(in srgb, var(--accent) 18%, transparent), transparent 66%),
    linear-gradient(180deg, transparent, color-mix(in srgb, var(--accent) 12%, var(--bg)) 14% 86%, transparent);
}
.ia-mood-glacier .ia-media, .ia-mood-glacier .ia-sticky-card {
  border: 1px solid color-mix(in srgb, var(--accent) 18%, transparent);
  box-shadow:
    0 24px 62px color-mix(in srgb, var(--accent-2) 14%, transparent),
    0 1px 0 rgba(255,255,255,.82) inset;
}
.ia-mood-glacier .ia-frame-screen {
  background: linear-gradient(145deg, color-mix(in srgb, var(--accent) 10%, var(--surface)), var(--surface));
}
.ia-mood-glacier .ia-sticky-media figure:nth-child(odd) { transform: translateX(-3.5%); }
.ia-mood-glacier .ia-sticky-media figure:nth-child(even) { transform: translateX(3.5%); }
.ia-mood-glacier [data-section-id="pg-rm-bleed"] {
  box-shadow: 0 -60px 100px color-mix(in srgb, var(--accent-2) 18%, transparent), 0 60px 100px color-mix(in srgb, var(--accent) 14%, transparent);
}
.ia-mood-ink .ia-display, .ia-mood-ink .ia-title {
  font-weight: 520;
  letter-spacing: -0.052em;
}
.ia-mood-ink .ia-hero-shade {
  background: linear-gradient(180deg, rgba(20,12,8,0.08), rgba(20,12,8,0.42) 60%, rgba(17,12,8,0.78));
}
.ia-mood-ink > section:not(:first-child):not(.ia-tone-invert):not(.ia-tone-wash) {
  background:
    linear-gradient(112deg, transparent 0 12%, color-mix(in srgb, var(--accent) 5%, transparent) 12% 28%, transparent 28% 72%, color-mix(in srgb, var(--accent-2) 5%, transparent) 72% 84%, transparent 84%),
    repeating-linear-gradient(0deg, color-mix(in srgb, var(--text) 1.6%, transparent) 0 1px, transparent 1px 6px);
}
.ia-mood-ink > section:nth-child(2n):not(.ia-tone-invert) {
  background:
    linear-gradient(156deg, color-mix(in srgb, var(--accent) 7%, transparent) 0 34%, transparent 42% 68%, color-mix(in srgb, var(--accent-2) 6%, transparent) 76%, transparent 100%);
}
.ia-mood-ink .ia-tone-wash {
  background:
    linear-gradient(180deg, transparent, color-mix(in srgb, var(--accent) 13%, var(--bg)) 14%, color-mix(in srgb, var(--accent-2) 7%, var(--bg)) 86%, transparent);
}
.ia-mood-ink .ia-col { border-top: 2px solid color-mix(in srgb, var(--accent) 42%, transparent); }
.ia-mood-ink .ia-media, .ia-mood-ink .ia-sticky-card {
  border: 1px solid color-mix(in srgb, var(--accent) 15%, transparent);
  box-shadow:
    8px 10px 0 color-mix(in srgb, var(--accent) 5%, transparent),
    0 24px 62px color-mix(in srgb, var(--accent-2) 12%, transparent);
}
.ia-mood-ink .ia-sticky-media figure:nth-child(odd) { transform: rotate(-1.25deg) translateX(-2%); }
.ia-mood-ink .ia-sticky-media figure:nth-child(even) { transform: rotate(1.1deg) translateX(2%); }
[data-section-id="mi-solucao"] .ia-media { transform: perspective(1200px) rotateY(-2.5deg); }
[data-section-id="mi-hardware"] .ia-media { transform: perspective(1200px) rotateY(2.5deg); }
[data-section-id="mi-dito"] .ia-media { background: transparent; box-shadow: none; }
[data-section-id="mi-dito"] .ia-media img { mix-blend-mode: multiply; }
.ia-mood-grove .ia-hero-field {
  background:
    radial-gradient(88% 78% at 14% 0%, color-mix(in srgb, var(--accent) 62%, transparent), transparent 56%),
    radial-gradient(70% 64% at 92% 88%, color-mix(in srgb, var(--accent-2) 38%, #06140c), transparent 60%),
    linear-gradient(162deg, #08150e 0%, color-mix(in srgb, var(--accent) 28%, #10251b) 100%);
}
.ia-mood-grove > section:not(:first-child):not(.ia-tone-invert):not(.ia-tone-wash) {
  background:
    radial-gradient(circle at 108% 12%, color-mix(in srgb, var(--accent) 10%, transparent), transparent 28%),
    repeating-linear-gradient(118deg, transparent 0 46px, color-mix(in srgb, var(--accent) 3.5%, transparent) 46px 48px);
}
.ia-mood-grove .ia-tone-wash {
  background:
    radial-gradient(70% 90% at 8% 80%, color-mix(in srgb, var(--accent) 16%, transparent), transparent 62%),
    linear-gradient(180deg, transparent, color-mix(in srgb, var(--accent) 10%, var(--bg)) 18% 84%, transparent);
}
.ia-mood-grove .ia-stats > div {
  position: relative;
  overflow: hidden;
  border-radius: calc(var(--radius) * .9);
  border-top-color: var(--accent);
  background:
    radial-gradient(circle at 88% -10%, color-mix(in srgb, var(--accent) 16%, transparent), transparent 42%),
    color-mix(in srgb, currentColor 4%, transparent);
}
.ia-mood-grove .ia-stat-value,
.ia-mood-grove .ia-stat-label { position: relative; z-index: 1; }
.ia-mood-grove .ia-stats > div::before {
  content: "";
  position: absolute;
  top: -28%;
  right: -16%;
  width: min(46%, 140px);
  aspect-ratio: 1;
  border-radius: 50%;
  pointer-events: none;
  background:
    repeating-conic-gradient(from 0deg, color-mix(in srgb, var(--accent) 55%, transparent) 0 8deg, transparent 8deg 18deg);
  animation: ia-spin 18s linear infinite;
  mask-image: radial-gradient(circle, transparent 52%, #000 54% 76%, transparent 78%);
  -webkit-mask-image: radial-gradient(circle, transparent 52%, #000 54% 76%, transparent 78%);
}
.ia-mood-grove {
  --pad: clamp(20px, 4.4vw, 56px);
  --section-y: clamp(26px, 3.4vh, 42px);
  --flow-xs: 6px;
  --flow-sm: 10px;
  --flow-md: 16px;
  --flow-lg: 22px;
  --distance: 22px;
  --stagger: 55ms;
  --display: clamp(1.7rem, 3.3vw, 2.45rem);
  --title-size: clamp(1.32rem, 2.1vw, 1.72rem);
  --lead-size: clamp(.98rem, 1.08vw, 1.08rem);
}
.ia-mood-grove .ia-col { border-top-color: color-mix(in srgb, var(--accent) 28%, transparent); }
.ia-mood-grove .ia-display {
  font-size: clamp(1.7rem, 3.3vw, 2.45rem);
  max-width: 22ch;
  line-height: 1.08;
}
.ia-mood-grove .ia-title {
  font-size: clamp(1.32rem, 2.1vw, 1.72rem);
  max-width: 28ch;
}
.ia-mood-grove .ia-lead {
  font-size: clamp(.98rem, 1.08vw, 1.08rem);
  line-height: 1.5;
  max-width: 44em;
}
.ia-mood-grove .ia-kicker { font-size: .7rem; letter-spacing: .16em; }
.ia-mood-grove .ia-hero { min-height: 78dvh; padding: 72px var(--pad) 36px; }
.ia-mood-grove .ia-hero .ia-display {
  max-width: 18ch;
  font-size: clamp(1.85rem, 4vw, 2.7rem);
}
.ia-mood-grove .ia-hero .ia-lead { max-width: 38em; }
.ia-mood-grove .ia-hero-copy { width: min(640px, 92vw); }
.ia-mood-grove .ia-statement {
  min-height: 0;
  padding-block: 8px;
}
.ia-mood-grove .ia-statement .ia-display {
  max-width: 28ch;
  font-size: clamp(1.35rem, 2.4vw, 1.85rem);
  line-height: 1.2;
}
.ia-mood-grove .ia-height-compact .ia-section { padding-block: clamp(22px, 3vh, 36px); }
.ia-mood-grove .ia-height-compact .ia-statement { min-height: 0; }
.ia-mood-grove .ia-height-compact .ia-hero { min-height: 78dvh; }
.ia-mood-grove .ia-height-compact .ia-bleed { min-height: 42dvh; }
.ia-mood-grove .ia-stats { padding: 8px 0 0; gap: 10px; }
.ia-mood-grove .ia-stats > div {
  min-height: 0;
  padding: 16px 14px 14px;
}
.ia-mood-grove .ia-stat-value {
  font-size: clamp(1.65rem, 3vw, 2.25rem);
}
.ia-mood-grove .ia-stat-label {
  margin-top: 6px;
  font-size: .9rem;
  color: color-mix(in srgb, currentColor 84%, transparent);
}
.ia-mood-grove .ia-cols {
  gap: 16px 14px;
}
.ia-mood-grove .ia-col { padding-top: 10px; }
.ia-mood-grove .ia-cols[data-n="4"] { grid-template-columns: repeat(4, minmax(0, 1fr)); }
.ia-mood-grove .ia-cols[data-n="5"] { grid-template-columns: repeat(5, minmax(0, 1fr)); }
.ia-mood-grove .ia-cols .ia-title {
  font-size: clamp(1.02rem, 1.25vw, 1.18rem);
  max-width: none;
}
.ia-mood-grove .ia-cols .ia-lead {
  font-size: clamp(.92rem, 1vw, 1rem);
}
.ia-mood-grove .ia-gallery-head { margin-bottom: 16px; }
.ia-mood-grove .ia-sticky { gap: 24px; }
.ia-mood-grove .ia-sticky-copy { top: 20px; padding-bottom: 12px; }
.ia-mood-grove .ia-v-chapters .ia-sticky-media { gap: 22px; }
.ia-mood-grove .ia-v-chapters .ia-sticky-item { gap: 16px; max-width: none; }
.ia-mood-grove .ia-v-chapters .ia-sticky-card { max-height: 34vh; padding: 8px; }
.ia-mood-grove .ia-split { gap: 24px; align-items: center; }
.ia-mood-grove .ia-idx {
  width: 32px;
  height: 32px;
  margin-bottom: 8px;
  font-size: .62rem;
}
[data-section-id="pxa-hero"] .ia-hero-mark {
  width: min(168px, 42vw);
  max-width: none;
  max-height: 64px;
  margin-bottom: 12px;
  padding: 6px 10px;
  mix-blend-mode: normal;
  background: rgba(16, 24, 18, .28);
  border: 1px solid rgba(255,255,255,.16);
  border-radius: 16px;
  box-shadow: 0 12px 28px rgba(0,0,0,.2);
  backdrop-filter: blur(18px) saturate(1.15);
  -webkit-backdrop-filter: blur(18px) saturate(1.15);
}
[data-section-id="pxa-hero"] .ia-hero::before {
  content: "CIRCULAR";
  position: absolute;
  z-index: 0;
  right: -8vw;
  top: 2%;
  font: 720 clamp(2.2rem, 7vw, 5rem)/.8 var(--font-display);
  letter-spacing: -.065em;
  color: rgba(255,255,255,.06);
  pointer-events: none;
  transform: translate3d(calc(var(--hero-out, 0) * -48px), calc(var(--hero-out, 0) * 18px), 0);
}
[data-section-id="pxa-hero"] .ia-hero-shade::before {
  content: "CYCLE";
  position: absolute;
  z-index: 0;
  left: -10vw;
  bottom: 6%;
  font: 720 clamp(2rem, 6vw, 4.2rem)/.8 var(--font-display);
  letter-spacing: -.07em;
  color: rgba(255,255,255,.045);
  pointer-events: none;
  transform: translate3d(calc(var(--hero-out, 0) * 56px), calc(var(--hero-out, 0) * -22px), 0);
}
[data-section-id="pxa-hero"] .ia-hero::after,
[data-section-id="pxa-hero"] .ia-hero-shade::after {
  content: "";
  position: absolute;
  z-index: 0;
  right: -10vw;
  bottom: -22%;
  width: min(52vw, 640px);
  aspect-ratio: 1;
  border-radius: 50%;
  pointer-events: none;
  background:
    repeating-conic-gradient(
      from 0deg,
      rgba(255,255,255,.16) 0 5deg,
      transparent 5deg 13deg
    );
  mask-image: radial-gradient(circle, transparent 58%, #000 61% 76%, transparent 78%);
  -webkit-mask-image: radial-gradient(circle, transparent 58%, #000 61% 76%, transparent 78%);
  opacity: .42;
  animation: ia-spin 42s linear infinite;
}
[data-section-id="pxa-hero"] .ia-hero-shade::after {
  right: auto;
  left: -16vw;
  bottom: auto;
  top: -18%;
  width: min(38vw, 440px);
  opacity: .28;
  animation-duration: 56s;
  animation-direction: reverse;
}
[data-section-id="pxa-start"] .ia-media,
[data-section-id="pxa-start"] .ia-media.ia-frame-photo,
[data-section-id="pxa-start"] .ia-media.ia-frame-logo,
[data-section-id="pxa-start"] .ia-media.ia-frame-auto,
[data-section-id="pxa-start"] .ia-media.ia-frame-screen {
  position: relative;
  aspect-ratio: 1;
  width: min(78%, 300px);
  max-height: none;
  margin-inline: auto;
  border-radius: 0 !important;
  overflow: visible !important;
  background: none !important;
  box-shadow: none !important;
  isolation: auto;
}
[data-section-id="pxa-start"] .ia-media[data-reveal] {
  clip-path: none !important;
  filter: none;
  transform: none;
}
[data-section-id="pxa-start"] .ia-media img,
[data-section-id="pxa-start"] .ia-frame-logo img,
[data-section-id="pxa-start"] .ia-frame-photo img,
[data-section-id="pxa-start"] .ia-frame-screen img {
  width: 100%;
  height: 100%;
  max-width: 100%;
  max-height: none;
  object-fit: contain;
  object-position: center;
  background: none !important;
  border-radius: 50%;
  transform-origin: 50% 50%;
  -webkit-mask-image: radial-gradient(circle closest-side at 50% 50%, #000 99%, transparent 100%);
  mask-image: radial-gradient(circle closest-side at 50% 50%, #000 99%, transparent 100%);
  filter: drop-shadow(0 16px 28px rgba(16, 37, 27, .2));
  animation: ia-spin 8s linear infinite;
  animation-play-state: paused;
}
[data-section-id="pxa-start"].ia-live .ia-media img {
  animation-play-state: running;
}
[data-section-id="pxa-start"] .ia-media::before,
[data-section-id="pxa-start"] .ia-media::after {
  content: none !important;
  display: none !important;
}
[data-section-id="pxa-process"] .ia-cols,
[data-section-id="pxa-pillars"] .ia-cols {
  position: relative;
}
[data-section-id="pxa-process"] .ia-cols::before {
  content: "";
  position: absolute;
  inset: 8% 2% auto;
  height: 2px;
  background: linear-gradient(90deg, transparent, color-mix(in srgb, var(--accent) 55%, transparent), transparent);
  opacity: calc(.18 + var(--section-progress, 0) * .5);
  pointer-events: none;
}
[data-section-id="pxa-process"] .ia-idx,
[data-section-id="pxa-pillars"] .ia-idx,
[data-section-id="pxa-cycle"] .ia-idx,
[data-section-id="pxa-standards"] .ia-idx {
  width: 32px;
  height: 32px;
  display: grid;
  place-items: center;
  border-radius: 50%;
  margin-bottom: 8px;
  letter-spacing: 0;
  font-size: .62rem;
  font-weight: 700;
  color: var(--text);
  background:
    radial-gradient(circle, var(--surface) 0 54%, transparent 56%),
    repeating-conic-gradient(from 0deg, var(--accent) 0 10deg, transparent 10deg 20deg);
  animation: ia-spin 16s linear infinite;
}
[data-section-id="pxa-process"] .ia-col,
[data-section-id="pxa-pillars"] .ia-col {
  border-top: 0;
}
[data-section-id="pxa-products"] .ia-sticky {
  grid-template-columns: 1fr;
  gap: 18px;
}
[data-section-id="pxa-products"] .ia-sticky-copy {
  position: relative;
  top: auto;
  max-width: 46rem;
  padding-bottom: 4px;
}
[data-section-id="pxa-products"] .ia-sticky-media {
  gap: 0;
  padding: 0;
}
[data-section-id="pxa-products"] .ia-v-chapters .ia-sticky-item,
[data-section-id="pxa-products"] .ia-sticky-item {
  display: grid;
  grid-template-columns: minmax(0, 1.15fr) minmax(0, 1fr);
  gap: clamp(20px, 3vw, 40px);
  align-items: center;
  max-width: none;
  padding: 22px 0;
  border-top: 1px solid color-mix(in srgb, var(--accent) 22%, transparent);
}
[data-section-id="pxa-products"] .ia-sticky-item:nth-child(even) {
  grid-template-columns: minmax(0, 1fr) minmax(0, 1.15fr);
}
[data-section-id="pxa-products"] .ia-sticky-item:nth-child(even) .ia-sticky-card {
  order: 2;
}
[data-section-id="pxa-products"] .ia-sticky-card {
  position: relative;
  width: 100%;
  max-height: none;
  aspect-ratio: 16 / 10;
  padding: 0;
  border-radius: 18px;
  background: #12180f;
  box-shadow: 0 18px 40px rgba(16, 37, 27, .16);
  overflow: hidden;
}
[data-section-id="pxa-products"] .ia-sticky-card img {
  width: 100%;
  height: 100%;
  max-height: none;
  object-fit: cover;
}
[data-section-id="pxa-products"] .ia-sticky-copy,
[data-section-id="pxa-products"] .ia-chapter-cap { position: relative; z-index: 3; }
[data-section-id="pxa-products"] .ia-chapter-cap {
  margin: 0;
  padding: 0;
  border: 0;
  max-width: none;
}
[data-section-id="pxa-products"] .ia-chapter-n {
  font: 720 clamp(1.8rem, 3vw, 2.4rem)/1 var(--font-display);
  letter-spacing: -.05em;
  color: var(--accent);
}
[data-section-id="pxa-products"] .ia-chapter-cap strong {
  font-size: clamp(1.2rem, 1.8vw, 1.5rem);
  max-width: none;
}
[data-section-id="pxa-products"] .ia-chapter-cap p {
  margin-top: 10px;
  font-size: .98rem;
  line-height: 1.5;
}
[data-section-id="pxa-products"] .ia-sticky-card::before {
  display: none;
}
[data-section-id="pxa-applications"] .ia-inner {
  display: flex;
  flex-direction: column;
  align-items: stretch;
  width: 100%;
}
[data-section-id="pxa-applications"] .ia-gallery-head {
  text-align: center;
  max-width: none;
  margin-bottom: 18px;
}
[data-section-id="pxa-applications"] .ia-gallery-head .ia-title {
  max-width: none;
  margin-inline: auto;
}
[data-section-id="pxa-applications"] .ia-grid {
  grid-template-columns: repeat(4, minmax(0, 1fr));
  grid-auto-rows: 1fr;
  align-items: stretch;
  gap: 12px;
  width: 100%;
  max-width: none;
  margin-inline: 0;
}
[data-section-id="pxa-applications"] .ia-tile,
[data-section-id="pxa-applications"] .ia-frame-photo {
  position: relative;
  display: flex;
  flex-direction: column;
  align-items: center;
  height: 100%;
  aspect-ratio: auto;
  padding: 16px 14px 14px;
  background: rgba(255,255,255,.12);
  border: 1px solid rgba(255,255,255,.22);
  box-shadow: none;
  overflow: hidden;
  text-align: center;
  transition: transform .5s var(--ease), background .5s ease;
}
[data-section-id="pxa-applications"] .ia-tile:hover {
  transform: translateY(-4px);
  background: rgba(255,255,255,.18);
}
[data-section-id="pxa-applications"] .ia-tile img,
[data-section-id="pxa-applications"] .ia-frame-photo img,
[data-section-id="pxa-applications"] .ia-frame-screen img {
  width: clamp(88px, 38%, 128px);
  height: auto;
  aspect-ratio: 1;
  max-width: 128px;
  max-height: 128px;
  margin: 0 auto;
  object-fit: cover;
  object-position: center;
  border-radius: 50%;
  clip-path: none;
  background: #0d1a12;
  padding: 0;
  box-shadow: 0 0 0 2px #fff, 0 0 0 4px var(--accent);
}
[data-section-id="pxa-applications"] .ia-tile::before {
  display: none;
}
[data-section-id="pxa-applications"] .ia-cap {
  flex: 1;
  display: flex;
  flex-direction: column;
  align-items: center;
  margin-top: 12px;
  max-width: 22em;
  color: #f4f7f1;
  font-size: .84rem;
  font-weight: 450;
  line-height: 1.3;
  letter-spacing: -0.014em;
  text-align: center;
}
[data-section-id="pxa-applications"] .ia-cap strong {
  display: block;
  min-height: 0;
  margin-bottom: 4px;
  color: #fff;
  font-size: .96em;
  font-weight: 640;
  line-height: 1.2;
  letter-spacing: -0.03em;
}
[data-section-id="pxa-yields"] .ia-stats {
  grid-template-columns: repeat(4, minmax(0, 1fr));
}
[data-section-id="pxa-cycle"] .ia-cols {
  position: relative;
}
[data-section-id="pxa-cycle"] .ia-cols::after {
  content: "";
  position: absolute;
  left: 8%;
  right: 8%;
  top: 16px;
  height: 2px;
  pointer-events: none;
  background: linear-gradient(90deg, transparent, color-mix(in srgb, var(--accent) 55%, transparent), transparent);
  opacity: .45;
}
.ia-mood-grove [data-section-id="pxa-cycle"].ia-has-bridge .ia-section {
  padding-bottom: clamp(88px, 12vh, 128px);
}
[data-section-id="pxa-cycle"] .ia-bridge {
  bottom: 10px;
  flex-direction: column;
  gap: 10px;
  filter: none;
}
[data-section-id="pxa-cycle"] .ia-bridge::before {
  content: "";
  position: absolute;
  left: 50%;
  top: 42%;
  width: min(70vw, 620px);
  height: 1px;
  transform: translate(-50%, -50%);
  pointer-events: none;
  background: linear-gradient(90deg, transparent, color-mix(in srgb, var(--accent) 70%, transparent), transparent);
  opacity: .55;
}
[data-section-id="pxa-cycle"] .ia-bridge-ring .ia-bridge-visual {
  width: clamp(72px, 8vw, 96px);
  box-shadow:
    0 10px 22px rgba(16, 37, 27, .14),
    inset 0 0 0 2px color-mix(in srgb, var(--accent) 42%, transparent);
}
[data-section-id="pxa-cycle"] .ia-bridge-label {
  position: relative;
  z-index: 1;
  max-width: none;
  color: var(--accent);
  text-align: center;
  font-size: .62rem;
  letter-spacing: .18em;
}
.ia-mood-grove [data-section-id="pxa-process"] .ia-section {
  padding-top: clamp(36px, 6vh, 56px);
}
.ia-mood-grove [data-section-id="pxa-pillars"].ia-has-bridge .ia-section {
  padding-bottom: clamp(88px, 12vh, 128px);
}
[data-section-id="pxa-pillars"] .ia-bridge {
  bottom: 10px;
  flex-direction: column;
  gap: 10px;
  filter: none;
}
[data-section-id="pxa-pillars"] .ia-bridge::before {
  content: "";
  position: absolute;
  left: 50%;
  top: 38%;
  width: min(70vw, 620px);
  height: 9px;
  transform: translate(-50%, -50%);
  pointer-events: none;
  background: repeating-linear-gradient(
    90deg,
    color-mix(in srgb, var(--accent) 58%, transparent) 0 7px,
    transparent 7px 15px
  );
  mask-image: linear-gradient(90deg, transparent, #000 16%, #000 84%, transparent);
  -webkit-mask-image: linear-gradient(90deg, transparent, #000 16%, #000 84%, transparent);
  opacity: .38;
}
[data-section-id="pxa-pillars"] .ia-bridge-orbit .ia-bridge-visual {
  width: 78px;
  border: 0;
  background:
    radial-gradient(circle, var(--surface) 0 26%, transparent 28%),
    repeating-conic-gradient(
      from 0deg,
      color-mix(in srgb, var(--text) 78%, #000) 0 9deg,
      color-mix(in srgb, var(--accent) 55%, var(--text)) 9deg 13deg
    );
  box-shadow:
    0 10px 22px rgba(16, 37, 27, .14),
    inset 0 0 0 2px color-mix(in srgb, var(--accent) 40%, transparent);
  mask-image: radial-gradient(circle, transparent 0 24%, #000 26% 49%, transparent 51%);
  -webkit-mask-image: radial-gradient(circle, transparent 0 24%, #000 26% 49%, transparent 51%);
  animation: ia-spin 12s linear infinite;
}
[data-section-id="pxa-pillars"] .ia-bridge-orbit .ia-bridge-visual::after {
  inset: -10px;
  border-style: dotted;
  border-color: color-mix(in srgb, var(--accent) 50%, transparent);
}
[data-section-id="pxa-pillars"] .ia-bridge-label {
  position: relative;
  z-index: 1;
  max-width: none;
  color: var(--accent);
  text-align: center;
  font-size: .62rem;
  letter-spacing: .18em;
}
.ia-mood-grove [data-section-id="pxa-standards"] .ia-section {
  padding-top: clamp(36px, 6vh, 56px);
}
[data-section-id="pxa-plant"] .ia-bleed-cap {
  z-index: 4;
  max-width: min(34rem, calc(100% - (var(--pad) * 2)));
}
[data-section-id="pxa-plant"] .ia-bleed-media::after {
  z-index: 0;
  content: "";
  position: absolute;
  right: -8vw;
  bottom: -18%;
  width: min(46vw, 560px);
  aspect-ratio: 1;
  border-radius: 50%;
  pointer-events: none;
  background:
    repeating-conic-gradient(
      from 0deg,
      rgba(255,255,255,.2) 0 6deg,
      transparent 6deg 15deg
    );
  animation: ia-spin 40s linear infinite;
  mask-image: radial-gradient(circle, transparent 56%, #000 58% 74%, transparent 76%);
  -webkit-mask-image: radial-gradient(circle, transparent 56%, #000 58% 74%, transparent 76%);
  opacity: .38;
}
[data-section-id="pxa-close"] .ia-media {
  width: min(196px, 46vw);
  aspect-ratio: 1;
  justify-self: center;
  padding: 10px;
  background: #fff;
  border-radius: 22px;
  box-shadow: 0 18px 46px rgba(0,0,0,.22);
  overflow: hidden;
}
[data-section-id="pxa-close"] .ia-media img {
  width: 100%;
  height: 100%;
  max-height: none;
  object-fit: contain;
  border-radius: 0;
  background: #fff;
  image-rendering: -webkit-optimize-contrast;
  image-rendering: crisp-edges;
  image-rendering: pixelated;
}

${editorMode ? '''
[data-section-id] { cursor: pointer; position: relative; }
[data-section-id].ia-selected::after {
  content: "";
  position: absolute;
  inset: 8px;
  border: 2px solid var(--accent);
  border-radius: 16px;
  pointer-events: none;
  box-shadow: 0 0 0 1px rgba(0,0,0,0.12);
}
''' : ''}

@media (max-width: 860px) and (orientation: portrait) {
  img[style*="--focus-mobile-x"] {
    object-position: var(--focus-mobile-x) var(--focus-mobile-y) !important;
  }
  .ia-split, .ia-sticky, .ia-band { grid-template-columns: 1fr; }
  .ia-split, .ia-split.is-flip { grid-template-columns: 1fr; }
  .ia-cols[data-n], .ia-cols[data-n="2"], .ia-cols[data-n="3"],
  .ia-cols[data-n="4"], .ia-cols[data-n="5"], .ia-cols[data-n="6"] { grid-template-columns: 1fr; }
  .ia-sticky-copy { position: relative; top: 0; padding-bottom: 22px; }
  .ia-sticky-media { gap: 40px; padding: 0; }
  .ia-v-chapters .ia-sticky-item { grid-template-columns: 1fr; gap: 14px; }
  [data-section-id="pxa-products"] .ia-sticky-item,
  [data-section-id="pxa-products"] .ia-sticky-item:nth-child(even) {
    grid-template-columns: 1fr;
  }
  [data-section-id="pxa-products"] .ia-sticky-item:nth-child(even) .ia-sticky-card {
    order: 0;
  }
  [data-section-id="pxa-products"] .ia-sticky-card { aspect-ratio: 16 / 11; }
  .ia-v-chapters .ia-chapter-cap {
    padding: 14px 2px 0;
    border-left: 0;
    border-top: 1px solid var(--line);
  }
  .ia-hero { padding: calc(var(--pad) * 0.9) var(--pad) calc(var(--pad) * 1); }
  .ia-hero-copy { width: calc(100vw - (var(--pad) * 2)); max-width: calc(100vw - (var(--pad) * 2)); }
  .ia-hero .ia-lead { max-width: 100%; overflow-wrap: anywhere; }
  .ia-mood-ink .ia-hero .ia-display { max-width: 9ch; text-wrap: balance; }
  .ia-hero-mark { max-width: min(76vw, 420px); }
  [data-section-id="pxa-applications"] .ia-grid { grid-template-columns: 1fr 1fr; }
  [data-section-id="pxa-yields"] .ia-stats { grid-template-columns: 1fr 1fr; }
  [data-section-id="pxa-cycle"] .ia-cols::after { display: none; }
  .ia-mood-grove .ia-cols[data-n="5"] { grid-template-columns: 1fr; }
  [data-section-id="pxa-hero"] .ia-hero::before,
  [data-section-id="pxa-hero"] .ia-hero-shade::before {
    font-size: clamp(3.4rem, 22vw, 6.2rem);
  }
  .ia-band { flex-wrap: wrap; }
  .ia-band-media { width: min(200px, 70vw); }
  .ia-bridge { --bridge-scale: .78 !important; }
  .ia-bridge-beam { width: 76vw; }
  .ia-bridge-left { left: var(--pad); }
  .ia-bridge-right { right: var(--pad); }
}
@media (max-width: 860px) and (orientation: landscape) {
  .ia-hero { min-height: 100dvh; align-items: center; padding: 8vh 6vw; }
  .ia-hero-copy { width: min(620px, 52vw); max-width: 52vw; }
  .ia-display { font-size: clamp(2rem, 7vh, 3.6rem); }
  .ia-mood-grove .ia-display { font-size: clamp(1.8rem, 5.2vh, 2.6rem); }
  .ia-statement { min-height: 100dvh; }
  .ia-split, .ia-split.is-flip { grid-template-columns: 0.9fr 1.1fr; }
}
@media (min-width: 861px) and (orientation: portrait) {
  .ia-split, .ia-split.is-flip { grid-template-columns: 1fr; gap: 36px; }
  .ia-hero-copy { width: min(700px, 80vw); max-width: 80vw; }
  .ia-cols[data-n="4"] { grid-template-columns: 1fr 1fr; }
}
@media (max-height: 520px) and (orientation: landscape) {
  .ia-hero { min-height: 100dvh; padding: 6vh 6vw; }
  .ia-kicker { margin-bottom: 0.4em; }
}

@media (prefers-reduced-motion: reduce) {
  [data-reveal], [data-reveal="words"] .ia-w {
    opacity: 1 !important;
    transform: none !important;
    filter: none !important;
    clip-path: none !important;
    transition: none !important;
  }
  .ia-hero-media, .ia-hero-copy { transform: none !important; opacity: 1 !important; }
  .ia-ken-slow img, .ia-ken-brisk img { animation: none !important; }
  .ia-hero-field::after,
  [data-section-id="pxa-hero"] .ia-hero-mark { animation: none !important; }
  .ia-focus-sections > [data-section-id] { filter: none !important; transform: none !important; opacity: 1 !important; }
  .ia-media, .ia-sticky-card, .ia-tile, .ia-transition-sweep::before {
    animation: none !important;
    transform: none !important;
  }
  .ia-media-breathe img,
  .ia-media-pan img,
  .ia-media-focus img,
  .ia-media-glide img,
  .ia-media-roll img,
  .ia-media-spin img,
  .ia-media-sheen .ia-media::after,
  .ia-media-sheen .ia-sticky-card::after,
  .ia-media-sheen .ia-tile::after,
  .ia-transition-cycle::before,
  .ia-transition-cycle::after,
  [data-section-id="pxa-hero"] .ia-hero::after,
  [data-section-id="pxa-hero"] .ia-hero-shade::after,
  [data-section-id="pxa-products"] .ia-sticky-card::before,
  [data-section-id="pxa-plant"] .ia-bleed-media::after,
  [data-section-id="pxa-process"] .ia-idx,
  [data-section-id="pxa-pillars"] .ia-idx,
  .ia-mood-grove .ia-stats > div::before {
    animation: none !important;
    transform: none !important;
  }
  .ia-bridge, .ia-bridge * { animation: none !important; }
  [data-section-id="pxa-start"] .ia-media img {
    animation: none !important;
  }
  [data-section-id="pxa-process"] .ia-col,
  [data-section-id="pxa-pillars"] .ia-col {
    transform: none !important;
  }
}

@keyframes ia-orbit { to { transform: rotate(360deg); } }
@keyframes ia-bridge-float {
  from { translate: 0 -3px; }
  to { translate: 0 7px; }
}
@keyframes ia-float {
  from { transform: translate3d(0, 0, 0) rotate(-.15deg); }
  to { transform: translate3d(0, -12px, 0) rotate(.25deg); }
}
@keyframes ia-drift {
  from { transform: scale(1.002) translate3d(-.4%, 0, 0); }
  to { transform: scale(1.025) translate3d(.6%, -.35%, 0); }
}
@keyframes ia-pulse {
  from { box-shadow: 0 24px 64px color-mix(in srgb, var(--accent) 10%, transparent); }
  to { box-shadow: 0 38px 94px color-mix(in srgb, var(--accent) 25%, transparent); }
}
@keyframes ia-breathe {
  from { transform: scale(1); filter: saturate(.96); }
  to { transform: scale(1.028); filter: saturate(1.08); }
}
@keyframes ia-pan {
  from { transform: scale(1.025) translate3d(-1.2%, 0, 0); }
  to { transform: scale(1.025) translate3d(1.2%, -.35%, 0); }
}
@keyframes ia-sheen {
  0%, 18% { transform: translateX(-85%); opacity: 0; }
  34% { opacity: .9; }
  54%, 100% { transform: translateX(85%); opacity: 0; }
}
@keyframes ia-sweep {
  from { background-position: 140% 0; }
  to { background-position: -120% 0; }
}
@keyframes ia-aura {
  from { transform: translate3d(-3%, -2%, 0) rotate(-4deg) scale(1); opacity: .62; }
  to { transform: translate3d(4%, 3%, 0) rotate(6deg) scale(1.12); opacity: 1; }
}
@keyframes ia-ken {
  from { transform: scale(1.02) translate3d(0, 0, 0); }
  to { transform: scale(1.09) translate3d(-1.4%, -0.8%, 0); }
}
@keyframes ia-spin {
  to { transform: rotate(360deg); }
}
''';
}

String runtimeJs() {
  return r'''
(function () {
  var reduce = window.matchMedia('(prefers-reduced-motion: reduce)').matches ||
    new URLSearchParams(window.location.search).has('proof');
  var root = document.documentElement;

  function onScroll() {
    var y = window.scrollY || 0;
    var h = Math.max(1, document.body.scrollHeight - window.innerHeight);
    root.style.setProperty('--scroll', String(y / h));
    root.style.setProperty('--y', String(y));
  }

  function parallax() {
    document.querySelectorAll('[data-parallax].ia-live').forEach(function (el) {
      var amt = parseFloat(el.getAttribute('data-parallax') || '0');
      if (!amt) return;
      var r = el.getBoundingClientRect();
      var mid = r.top + r.height / 2 - window.innerHeight / 2;
      el.style.setProperty('--par', String(mid * amt * -0.1));
    });
  }

  function heroScrub() {
    document.querySelectorAll('.ia-hero').forEach(function (el) {
      var r = el.getBoundingClientRect();
      var h = Math.max(1, r.height);
      var p = Math.min(1, Math.max(0, -r.top / (h * 0.92)));
      el.style.setProperty('--hero-out', p.toFixed(3));
    });
  }

  function sectionFocus() {
    var page = document.querySelector('.ia-focus-sections');
    if (!page) return;
    var center = window.innerHeight * 0.5;
    page.querySelectorAll(':scope > [data-section-id]').forEach(function (el) {
      var r = el.getBoundingClientRect();
      var inside = r.top < center && r.bottom > center;
      var visible = r.bottom > 0 && r.top < window.innerHeight;
      var distance = inside ? 0 : Math.min(Math.abs(r.top - center), Math.abs(r.bottom - center));
      var raw = visible ? Math.min(1, distance / (window.innerHeight * .48)) : 0;
      var loss = raw * raw * (3 - 2 * raw);
      el.style.setProperty('--focus-loss', loss.toFixed(3));
      el.style.setProperty('--focus-opacity', (1 - loss * .12).toFixed(3));
      el.style.setProperty('--focus-scale', (1 - loss * .006).toFixed(4));
      el.classList.toggle('ia-current', inside);
      el.classList.toggle('ia-dim', loss > .02);
    });
  }

  function sectionMotion() {
    var vh = window.innerHeight;
    document.querySelectorAll('section[data-section-id].ia-live').forEach(function (el) {
      var r = el.getBoundingClientRect();
      var p = Math.min(1, Math.max(0, (vh - r.top) / (vh + r.height)));
      el.style.setProperty('--section-progress', p.toFixed(3));
      el.style.setProperty('--media-zoom', (1.02 - p * .02).toFixed(4));
      el.style.setProperty('--media-lift', ((.5 - p) * 28).toFixed(2) + 'px');
      el.style.setProperty('--roll-angle', (-8 + p * 16).toFixed(1) + 'deg');
    });
  }

  function frameOf(img) {
    var box = img.closest('.ia-media, .ia-sticky-card, .ia-tile');
    if (!box || box.getAttribute('data-framed') === '1') return;
    if (!box.classList.contains('ia-frame-auto')) return;
    var w = img.naturalWidth, h = img.naturalHeight;
    if (!w || !h) return;
    var r = w / h;
    box.classList.remove('ia-frame-auto');
    box.setAttribute('data-framed', '1');
    if (r >= 1.22) box.classList.add('ia-frame-screen');
    else if (r <= 0.7) box.classList.add('ia-frame-tall');
    else box.classList.add('ia-frame-screen');
  }

  function classify() {
    document.querySelectorAll('.ia-media img, .ia-sticky-card img, .ia-tile img').forEach(function (img) {
      if (img.complete) frameOf(img);
      else img.addEventListener('load', function () { frameOf(img); });
    });
  }

  function enableTilt() {
    if (reduce || window.matchMedia('(pointer: coarse)').matches) return;
    document.querySelectorAll('.ia-media-tilt .ia-media, .ia-media-tilt .ia-sticky-card, .ia-media-tilt .ia-tile').forEach(function (el) {
      var frame = 0;
      el.addEventListener('pointermove', function (event) {
        if (frame) cancelAnimationFrame(frame);
        frame = requestAnimationFrame(function () {
          var r = el.getBoundingClientRect();
          el.style.setProperty('--tilt-x', (((event.clientX - r.left) / r.width - .5) * 5).toFixed(2));
          el.style.setProperty('--tilt-y', (((event.clientY - r.top) / r.height - .5) * 5).toFixed(2));
        });
      });
      el.addEventListener('pointerleave', function () {
        el.style.setProperty('--tilt-x', '0');
        el.style.setProperty('--tilt-y', '0');
      });
    });
  }

  function enableCounters() {
    if (reduce) return;
    var counts = new IntersectionObserver(function (entries) {
      entries.forEach(function (entry) {
        if (!entry.isIntersecting || entry.target.dataset.counted) return;
        var el = entry.target;
        var original = el.textContent.trim();
        var match = original.match(/^([^0-9]*)([0-9][0-9,.]*)(.*)$/);
        if (!match) return;
        var value = Number(match[2].replace(/,/g, ''));
        if (!Number.isFinite(value) || value <= 0) return;
        var prefix = match[1], suffix = match[3];
        var grouped = match[2].indexOf(',') >= 0;
        el.dataset.counted = '1';
        var start = performance.now();
        function step(now) {
          var p = Math.min(1, (now - start) / 900);
          var current = Math.round(value * (1 - Math.pow(1 - p, 3)));
          el.textContent = prefix + (grouped ? current.toLocaleString('en-US') : String(current)) + suffix;
          if (p < 1) requestAnimationFrame(step);
        }
        requestAnimationFrame(step);
      });
    }, { threshold: .65 });
    document.querySelectorAll('.ia-stat-value').forEach(function (el) { counts.observe(el); });
  }

  function tick() {
    onScroll();
    if (!reduce) {
      parallax();
      heroScrub();
      sectionFocus();
      sectionMotion();
    }
  }

  var ticking = false;
  function schedule() {
    if (ticking) return;
    ticking = true;
    requestAnimationFrame(function () {
      tick();
      ticking = false;
    });
  }

  var twoStartX = null;
  document.addEventListener('touchstart', function (e) {
    if (e.touches.length === 2) {
      twoStartX = (e.touches[0].clientX + e.touches[1].clientX) / 2;
    }
  }, { passive: true });
  document.addEventListener('touchmove', function (e) {
    if (twoStartX == null || e.touches.length !== 2) return;
    var now = (e.touches[0].clientX + e.touches[1].clientX) / 2;
    if (now - twoStartX > 96) {
      twoStartX = null;
      if (window.flutter_inappwebview && window.flutter_inappwebview.callHandler) {
        window.flutter_inappwebview.callHandler('goBack');
      }
    }
  }, { passive: true });
  document.addEventListener('touchend', function () { twoStartX = null; }, { passive: true });
  document.addEventListener('touchcancel', function () { twoStartX = null; }, { passive: true });

  window.addEventListener('scroll', schedule, { passive: true });
  window.addEventListener('resize', schedule);
  schedule();
  classify();
  enableTilt();
  enableCounters();

  document.querySelectorAll('[data-reveal="words"]').forEach(function (el) {
    if (el.querySelector('a')) return;
    var text = el.textContent || '';
    var i = 0;
    el.innerHTML = text.split(/(\s+)/).map(function (part) {
      if (/^\s+$/.test(part)) return part;
      var html = '<span class="ia-w" style="--i:' + i + '">' + part + '</span>';
      i += 1;
      return html;
    }).join('');
  });

  document.querySelectorAll('[data-reveal]').forEach(function (el) {
    var r = el.getBoundingClientRect();
    if (r.top < window.innerHeight * 0.88) el.classList.add('in');
  });
  if (reduce) {
    document.querySelectorAll('[data-reveal]').forEach(function (el) { el.classList.add('in'); });
  } else {
    var io = new IntersectionObserver(function (entries) {
      entries.forEach(function (e) {
        if (e.isIntersecting) e.target.classList.add('in');
      });
    }, { threshold: 0.12, rootMargin: '0px 0px -8% 0px' });
    document.querySelectorAll('[data-reveal]').forEach(function (el) { io.observe(el); });
    var live = new IntersectionObserver(function (entries) {
      entries.forEach(function (e) {
        e.target.classList.toggle('ia-live', e.isIntersecting);
      });
      schedule();
    }, { rootMargin: '12% 0px 12% 0px' });
    document.querySelectorAll('[data-parallax], section[data-section-id]').forEach(function (el) { live.observe(el); });
  }

  window.iaHighlight = function (id, scroll) {
    document.querySelectorAll('[data-section-id]').forEach(function (el) {
      el.classList.toggle('ia-selected', el.getAttribute('data-section-id') === id);
    });
    if (scroll) {
      var selected = id && document.getElementById(id);
      if (selected) selected.scrollIntoView({
        behavior: reduce ? 'auto' : 'smooth',
        block: 'center'
      });
    }
  };

  function goHash(id) {
    var el = id && document.getElementById(id);
    if (!el) return false;
    el.scrollIntoView({ behavior: reduce ? 'auto' : 'smooth', block: 'start' });
    return true;
  }

  document.addEventListener('click', function (e) {
    var t = e.target;
    if (!t || !t.closest) return;
    var a = t.closest('a[href]');
    if (a) {
      var href = a.getAttribute('href') || '';
      if (href.charAt(0) === '#') {
        if (goHash(decodeURIComponent(href.slice(1)))) {
          e.preventDefault();
          e.stopPropagation();
          return;
        }
      }
      if (/^(https?:|mailto:|tel:|sms:)/i.test(href)) {
        e.preventDefault();
        e.stopPropagation();
        if (window.flutter_inappwebview && window.flutter_inappwebview.callHandler) {
          window.flutter_inappwebview.callHandler('openLink', href);
          return;
        }
        if (a.getAttribute('target') === '_blank') window.open(href, '_blank', 'noopener');
        else window.location.href = href;
        return;
      }
    }
    var s = t.closest('[data-section-id]');
    if (!s) return;
    var id = s.getAttribute('data-section-id');
    if (window.flutter_inappwebview && window.flutter_inappwebview.callHandler) {
      window.flutter_inappwebview.callHandler('sectionSelected', id);
    }
    window.iaHighlight(id);
  });

})();
''';
}
