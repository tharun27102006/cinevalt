import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

export default defineConfig({
  // Use relative asset paths so the site works when deployed via Zip/Netlify Drop
  base: './',
  plugins: [react()],
});
