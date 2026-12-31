<script lang="ts">
  import { fromAction } from 'svelte/attachments';
  import { sitePath } from '#lib/paths.js';
  import { portraitSizes, responsive } from '#lib/images.ts';
  import Arrow from '#lib/components/Arrow.svelte';
  import CurrentProjects from '#lib/components/CurrentProjects.svelte';
  import PageHead from '#lib/components/PageHead.svelte';
  import PhotoSpread from '#lib/components/PhotoSpread.svelte';
  import PerformanceNextSteps from '#lib/components/PerformanceNextSteps.svelte';
  import Recording from '#lib/components/Recording.svelte';
  import { paperMotion, callboardEntrance } from '#lib/motion.ts';
  import type { PageProps } from './$types.js';

  let { data }: PageProps = $props();
  let stagePhoto = $derived(data.stagePhoto);
</script>

<PageHead title="Finn Rutis" />

<section class="home-hero" aria-labelledby="artist-name">
  <div class="hero-heading">
    <h1 id="artist-name" class="artist-name"><span>Finn</span> <span>Rutis</span></h1>
    <div class="hero-links">
      <a class="text-link hero-links-slip" href={data.startRecording ? '#start-here' : sitePath('/performance-reel/')}>
        Watch me perform <Arrow dir={data.startRecording ? 'down' : 'next'} />
      </a>
      <a class="text-link hero-links-slip" href={sitePath('/resume/')}>See my resume <Arrow /></a>
    </div>
  </div>

  <div class="portrait-scene">
    <div class="portrait-layers" {@attach fromAction(paperMotion)} {@attach fromAction(callboardEntrance)}>
      <span class="portrait-backing" aria-hidden="true"></span>
      <div class="portrait-assembly">
        <div class="portrait-headshot">
          <figure class="portrait-card">
            <img {...responsive('portrait.jpg', portraitSizes())} alt="Finn Rutis, smiling in a blue shirt against a warm brown background." width="1536" height="1920" fetchpriority="high" decoding="async" />
            <figcaption class="portrait-caption">
              <span class="portrait-name">Finn Rutis</span>
              <span class="portrait-pronouns">they / them</span>
            </figcaption>
          </figure>
        </div>
        {#if stagePhoto}
          <div class="portrait-overlay">
            <div class="hero-contact-print">
              <div class="photo-layers">
                <div class="hero-print-hinge">
                  <a class="photo-mat" href={sitePath(stagePhoto.reel ?? `/media/${stagePhoto.file}`)} aria-label={`More from ${stagePhoto.note?.title}: ${stagePhoto.alt}`} data-transition-photo={stagePhoto.file}>
                    <img {...responsive(stagePhoto.file, portraitSizes(.4, .36))} alt="" width={stagePhoto.width} height={stagePhoto.height} decoding="async" />
                    <span class="hero-print-caption">{stagePhoto.note?.title}</span>
                  </a>
                  <span class="hero-print-tape" aria-hidden="true"></span>
                </div>
              </div>
            </div>
          </div>
        {/if}
      </div>
    </div>
  </div>

  <div class="bio-block">
    <p>Finn Rutis is a New York City based performance artist that is interested in using the magic of theatre to shine a light on unconscious parts of the human experience</p>
  </div>
</section>

{#if data.startRecording}
  <div class="home-recording" id="start-here">
    <Recording video={data.startRecording} flyer resume={data.resumeDownload} />
  </div>
{/if}

<CurrentProjects shows={data.shows} />

<section class="performance-photos section-block" aria-labelledby="photos-title">
  <div class="spread-heading">
    <div>
      <h2 id="photos-title">On stage.</h2>
    </div>
    <a class="text-link" href={`${sitePath('/resume/')}#credits-title`}>Theatre credits <Arrow /></a>
  </div>
  <PhotoSpread photos={data.photos} />
</section>

<PerformanceNextSteps resume={data.resumeDownload} />

<style>
  @media (prefers-reduced-motion: no-preference) {
    :global(html:has(#start-here:target)) {
      scroll-behavior: smooth;
    }
  }

  .home-recording {
    container: home-recording / inline-size;
    margin-top: clamp(2rem, 4vw, 3rem);
    scroll-margin-top: 2rem;
  }
</style>
