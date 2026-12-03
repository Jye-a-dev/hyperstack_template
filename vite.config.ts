import 'dotenv/config';
import { fileURLToPath, URL } from 'node:url';
import tailwindcss from '@tailwindcss/vite';
import { defineConfig } from 'vite';
import { parseServerEnv } from './src/config/env.ts';

const env = parseServerEnv(process.env);

export default defineConfig({
  plugins: [tailwindcss()],
  resolve: {
    alias: {
      '@': fileURLToPath(new URL('./src', import.meta.url)),
    },
  },
  server: {
    host: true,
    port: env.PORT,
    strictPort: true,
  },
  preview: {
    host: true,
    port: env.PORT,
    strictPort: true,
  },
});
