<script lang="ts">
  import SiteHeader from '$lib/components/SiteHeader.svelte';
  import HeroSection from '$lib/components/HeroSection.svelte';
  import FeaturedInstruments from '$lib/components/FeaturedInstruments.svelte';
  import CategoriesRegions from '$lib/components/CategoriesRegions.svelte';
  import MusicLabPreview from '$lib/components/MusicLabPreview.svelte';
  import AiRecognitionPreview from '$lib/components/AiRecognitionPreview.svelte';
  import HeritageMission from '$lib/components/HeritageMission.svelte';
  import SiteFooter from '$lib/components/SiteFooter.svelte';
</script>

<SiteHeader />

<main>
  <HeroSection />
  <FeaturedInstruments />
  <CategoriesRegions />
  <MusicLabPreview />
  <AiRecognitionPreview />
  <HeritageMission />
</main>

<SiteFooter />
