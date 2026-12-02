import inertia from '@inertiajs/vite'
import tailwindcss from '@tailwindcss/vite'
import vue from '@vitejs/plugin-vue'
import { defineConfig, type Plugin } from 'vite'
import RubyPlugin from 'vite-plugin-ruby'

// vite-plugin-ruby makes the dev server listen on config/vite.json's host
// (localhost). Inside the Docker container it must listen on every interface so
// the browser on the host can reach it through the published port 3036; asset
// URLs keep using localhost:3036. Registered after RubyPlugin so it wins.
const listenOnAllInterfaces: Plugin = {
  name: 'listen-on-all-interfaces',
  config: () => ({ server: { host: '0.0.0.0' } }),
}

export default defineConfig({
  plugins: [tailwindcss(), RubyPlugin(), listenOnAllInterfaces, inertia(), vue()],
})
