<script lang="ts">
  import '$lib/styles/tokens.css';
  import { locale } from '$lib/i18n/store';
  import { initTheme } from '$lib/theme/store';
  import { browser } from '$app/environment';

  let { children } = $props();

  $effect(() => {
    if (browser) {
      initTheme();
      document.documentElement.lang = $locale;
    }
  });
</script>

{@render children()}
