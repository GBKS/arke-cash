<script setup lang="ts">
import kit from '~/data/press-kit.json'
import screenSizes from '~/data/screen-sizes.json'

const { data: page } = await useAsyncData('press', () =>
  queryCollection('content').path('/press').first()
)

const title = 'Press kit'
const description = 'Logos, app icon, slides, screenshots, imagery and descriptions of Arké, ready to download.'

useSeoMeta({
  title,
  description,
  ogTitle: title,
  ogDescription: description,
  twitterTitle: title,
  twitterDescription: description
})

const zipSize = `${Math.round(kit.zipBytes / 1_000_000)} MB`
const slidesPdfSize = `${Math.round(kit.slidesPdfBytes / 1_000_000)} MB`
const screenCount = Object.keys(screenSizes).length

// Each logo file is shown on the background it is meant for.
const logoLabels: Record<string, { label: string, background: string }> = {
  'arke-wordmark-dark': { label: 'Dark, for light backgrounds', background: 'light' },
  'arke-wordmark-gold': { label: 'Gold, for dark backgrounds', background: 'dark' },
  'arke-wordmark-white': { label: 'White, for photos and dark backgrounds', background: 'photo' }
}

const logos = kit.logos.map(name => ({
  name,
  label: logoLabels[name]?.label ?? name,
  background: logoLabels[name]?.background ?? 'light'
}))

const icons = [
  { file: 'arke-icon', label: 'Light', alt: 'The Arké app icon: a dark serif A on gold' },
  { file: 'arke-icon-dark', label: 'Dark', alt: 'The Arké app icon, dark version: a gold serif A on black' }
]

const colors = [
  { name: 'Gold', hex: '#F8D175', ink: '#291400' },
  { name: 'Espresso', hex: '#291400', ink: '#F8D175' },
  { name: 'Night', hex: '#0D0D0F', ink: '#FFFFFF' },
  { name: 'Paper', hex: '#F3F0EB', ink: '#1E1511' }
]
</script>

<template>
  <div class="content-page press-page">
    <div class="header">
      <h1><NuxtLink to="/">Arké</NuxtLink> Press kit</h1>
    </div>

    <div class="intro">
      <p>Logos, the app icon, slides, screenshots, imagery and ready-to-paste descriptions, for articles, talks and meetups. Use what you need. The guidelines are short and at the bottom of this page.</p>
      <a href="/press/arke-press-kit.zip" class="download" download>Download everything (zip, {{ zipSize }})</a>
    </div>

    <div class="assets">
      <section id="logo">
        <h2><a href="#logo">Logo</a></h2>
        <div class="logos">
          <figure v-for="logo in logos" :key="logo.name" :class="['tile', `-${logo.background}`]">
            <div class="art">
              <img :src="`/press/logo/${logo.name}.svg`" :alt="`Arké wordmark, ${logo.label.toLowerCase()}`" />
            </div>
            <figcaption>
              <p>{{ logo.label }}</p>
              <div class="links">
                <a :href="`/press/logo/${logo.name}.svg`" download>SVG</a>
                <a :href="`/press/logo/${logo.name}.png`" download>PNG</a>
              </div>
            </figcaption>
          </figure>
        </div>
      </section>

      <section id="icon">
        <h2><a href="#icon">App icon and colors</a></h2>
        <div class="identity">
          <div class="icons">
            <figure v-for="icon in icons" :key="icon.file" class="app-icon">
              <img :src="`/press/icon/${icon.file}-512.png`" width="512" height="512" :alt="icon.alt" />
              <figcaption>
                <p>{{ icon.label }}</p>
                <div class="links">
                  <a v-for="size in [1024, 512, 180]" :key="size" :href="`/press/icon/${icon.file}-${size}.png`" download>{{ size }} px</a>
                </div>
              </figcaption>
            </figure>
          </div>

          <div class="palette">
            <div v-for="color in colors" :key="color.hex" class="swatch" :style="{ backgroundColor: color.hex, color: color.ink }">
              <span class="name">{{ color.name }}</span>
              <span class="hex">{{ color.hex }}</span>
            </div>
            <p class="type">Headlines are set in <a href="https://fonts.google.com/specimen/DM+Serif+Display" target="_blank">DM Serif Display</a>. The app uses the iPhone's system font.</p>
          </div>
        </div>
      </section>

      <section v-if="kit.slides.length" id="slides">
        <h2><a href="#slides">Slides</a></h2>
        <p class="note">Ready-made 16:9 slides for talks and meetups. Use them as they are, or pick the ones you need.</p>
        <a href="/press/slides/arke-slides.pdf" class="pdf" download>All slides as a PDF ({{ slidesPdfSize }})</a>

        <div class="grid -slides">
          <figure v-for="name in kit.slides" :key="name">
            <a :href="`/press/slides/arke-slide-${name}.jpg`" download>
              <img :src="`/press/previews/slide-${name}.webp`" width="960" height="540" :alt="`Arké slide: ${name.replace(/-/g, ' ')}`" loading="lazy" />
            </a>
          </figure>
        </div>
      </section>

      <section id="screenshots">
        <h2><a href="#screenshots">Screenshots</a></h2>
        <p class="note">Looking for individual screens? See all {{ screenCount }} in the <NuxtLink to="/screens">screen gallery</NuxtLink>, with captions. The zip also has a set of full-resolution screenshots for your own layouts.</p>
      </section>

      <section id="imagery">
        <h2><a href="#imagery">Imagery</a></h2>
        <p class="note">Arké's visual language borrows from fashion editorials and surrealism. Some of these images are made with AI image tools.</p>
        <div class="grid">
          <figure v-for="name in kit.imagery" :key="name">
            <a :href="`/press/imagery/arke-${name}.jpg`" download>
              <img :src="`/press/previews/imagery-${name}.webp`" :alt="`Arké brand image: ${name.replace(/-/g, ' ')}`" loading="lazy" />
            </a>
          </figure>
        </div>
      </section>
    </div>

    <ContentRenderer v-if="page" class="content" :value="page" />

    <SiteFooter />

    <SiteMap />
  </div>
</template>

<style lang="scss" scoped>
@use '@/assets/css/variables.scss' as variables;
@use '@/assets/css/mixins.scss' as mixins;

.press-page {
  > .header,
  > .intro {
    width: 100%;
    max-width: 800px;
    padding-left: 15px;
    padding-right: 15px;
  }

  > .header h1 {
    font-size: clamp(44px, 12vw, 64px);
    white-space: nowrap;

    a {
      font-size: inherit;
      color: var(--gold);
    }
  }
}

.intro {
  p {
    font-size: 21px;
    line-height: 1.4;
    color: rgba(white, 0.85);
  }

  .download {
    display: inline-block;
    margin-top: 30px;
    padding: 12px 26px 14px;
    border-radius: 100px;
    background-color: #F8D175;
    color: #291400;
    font-size: 18px;
    font-weight: 600;

    &:hover {
      background-color: white;
    }
  }
}

// Assets sit on a warm light background, like the screen gallery.
.assets {
  --ink: #1E1511;
  --paper: #F3F0EB;

  align-self: stretch;
  margin-top: 80px;
  margin-bottom: 60px;
  padding-bottom: 100px;
  background-color: var(--paper);
  color: var(--ink);

  section {
    max-width: 1100px;
    margin: 0 auto;
    padding: 80px 15px 0;
    scroll-margin-top: 20px;
  }

  h2 {
    font-family: 'DM Serif Display';
    font-size: 40px;
    line-height: 1.1;
    font-weight: 400;
    margin-bottom: 24px;

    a {
      color: var(--ink);
    }
  }

  .note {
    max-width: 700px;
    margin-top: -8px;
    margin-bottom: 28px;
    font-size: 19px;
    line-height: 1.4;
    color: rgba(30, 21, 17, 0.75);

    a {
      color: var(--ink);
      text-decoration: underline;
    }
  }
}

figure {
  margin: 0;

  img {
    display: block;
    width: 100%;
    height: auto;
    border-radius: 12px;
  }

  figcaption {
    margin-top: 12px;

    p {
      font-size: 15px;
      line-height: 1.4;
      color: rgba(30, 21, 17, 0.85);
    }
  }
}

.links {
  display: flex;
  flex-wrap: wrap;
  gap: 6px 14px;
  margin-top: 4px;

  a {
    font-size: 14px;
    font-weight: 600;
    color: var(--ink);
    text-decoration: underline;
    text-underline-offset: 3px;
    text-decoration-color: rgba(30, 21, 17, 0.3);

    &:hover {
      text-decoration-color: currentColor;
    }
  }
}

.logos {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 24px;

  @include mixins.media-query(small) {
    grid-template-columns: minmax(0, 1fr);
  }

  .art {
    aspect-ratio: 3 / 2;
    border-radius: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 18%;

    img {
      border-radius: 0;
    }
  }

  .-light .art {
    background-color: white;
    box-shadow: 0 0 0 1px rgba(30, 21, 17, 0.1);
  }

  .-dark .art {
    background-color: #0D0D0F;
  }

  .-photo .art {
    background:
      linear-gradient(rgba(0, 0, 0, 0.45), rgba(0, 0, 0, 0.45)),
      url('/press/previews/imagery-dark-red-blue.webp') center / cover;
  }
}

.identity {
  display: grid;
  grid-template-columns: 340px minmax(0, 1fr);
  gap: 40px;
  align-items: start;

  @include mixins.media-query(small) {
    grid-template-columns: minmax(0, 1fr);
  }

  .icons {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 20px;
  }

  .app-icon img {
    border-radius: 22.5%;
  }
}

.palette {
  display: grid;
  grid-template-columns: repeat(4, minmax(0, 1fr));
  gap: 12px;

  @include mixins.media-query(small) {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }

  .swatch {
    aspect-ratio: 1;
    border-radius: 12px;
    padding: 14px;
    display: flex;
    flex-direction: column;
    justify-content: flex-end;
    box-shadow: 0 0 0 1px rgba(30, 21, 17, 0.1);

    .name {
      font-size: 16px;
      font-weight: 600;
    }

    .hex {
      font-size: 14px;
      font-family: ui-monospace, Menlo, monospace;
      opacity: 0.8;
    }
  }

  .type {
    grid-column: 1 / -1;
    margin-top: 8px;
    font-size: 16px;
    line-height: 1.4;
    color: rgba(30, 21, 17, 0.75);

    a {
      color: var(--ink);
      text-decoration: underline;
    }
  }
}

.pdf {
  display: inline-block;
  margin-bottom: 28px;
  padding: 10px 22px 12px;
  border-radius: 100px;
  background-color: var(--ink);
  color: var(--paper);
  font-size: 16px;
  font-weight: 600;

  &:hover {
    background-color: #291400;
  }
}

.grid.-slides {
  grid-template-columns: repeat(2, minmax(0, 1fr));

  @include mixins.media-query(small) {
    grid-template-columns: minmax(0, 1fr);
  }
}

// The brand images come in square and wide crops; show them all the same.
#imagery img {
  aspect-ratio: 3 / 2;
  object-fit: cover;
}

.grid {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 32px 24px;

  @include mixins.media-query(small) {
    grid-template-columns: minmax(0, 1fr);
  }
}
</style>
