import { fileURLToPath } from 'node:url'
import vue from '@vitejs/plugin-vue'
import { defineConfig } from 'vitest/config'

// Component tests run without vite-plugin-ruby (no Rails), so the "@" alias
// it provides is defined here too.
export default defineConfig({
  plugins: [vue()],
  resolve: {
    alias: { '@': fileURLToPath(new URL('./app/frontend', import.meta.url)) },
  },
  test: {
    environment: 'jsdom',
    include: ['app/frontend/**/*.test.ts'],
  },
})
