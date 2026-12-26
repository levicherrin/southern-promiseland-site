import { defineConfig } from 'astro/config';
import tailwindcss from '@tailwindcss/vite';

// SITE_BASE is only set for GitHub Pages previews, which live under /<repo-name>/.
export default defineConfig({
  site: process.env.SITE_URL ?? 'https://www.southernpromiseland.com',
  base: process.env.SITE_BASE || '/',
  vite: { plugins: [tailwindcss()] },
});
