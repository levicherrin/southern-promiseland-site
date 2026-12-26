import { defineConfig } from '@playwright/test';
const base = (process.env.SITE_BASE ?? '').replace(/\/$/, '');
export default defineConfig({
  testDir: 'tests',
  use: { baseURL: `http://localhost:4321${base}/` },
  projects: [
    { name: 'phone', use: { viewport: { width: 390, height: 844 }, hasTouch: true } },
    { name: 'desktop', use: { viewport: { width: 1360, height: 850 } } },
  ],
  webServer: { command: 'npm run preview -- --port 4321', port: 4321 },
});
