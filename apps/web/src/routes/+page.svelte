<script lang="ts">
  import SiteHeader from '$lib/components/SiteHeader.svelte';
  import HeroSection from '$lib/components/HeroSection.svelte';
  import FeaturedInstruments from '$lib/components/FeaturedInstruments.svelte';
  import LibraryExplorer from '$lib/components/LibraryExplorer.svelte';
  import SoundMap from '$lib/components/SoundMap.svelte';
  import CategoriesRegions from '$lib/components/CategoriesRegions.svelte';
  import CultureHub from '$lib/components/CultureHub.svelte';
  import CreativeStudio from '$lib/components/CreativeStudio.svelte';
  import MusicLabPreview from '$lib/components/MusicLabPreview.svelte';
  import AiRecognitionPreview from '$lib/components/AiRecognitionPreview.svelte';
  import LearningArcade from '$lib/components/LearningArcade.svelte';
  import HeritageMission from '$lib/components/HeritageMission.svelte';
  import SiteFooter from '$lib/components/SiteFooter.svelte';
</script>

<SiteHeader />

<main>
  <HeroSection />
  <FeaturedInstruments />
  <LibraryExplorer />
  <SoundMap />
  <CultureHub />
  <CreativeStudio />
  <AiRecognitionPreview />
  <LearningArcade />
  <CategoriesRegions />
  <MusicLabPreview />
  <HeritageMission />
</main>

<SiteFooter />
