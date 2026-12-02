import { createInertiaApp } from '@inertiajs/vue3'
import AppLayout from '@/layouts/AppLayout.vue'

const APP_NAME = 'Task Manager'

// Pages without the sidebar (the login page and the global "Page not found").
const PAGES_WITHOUT_LAYOUT = new Set(['Sessions/New', 'Errors/NotFound'])

createInertiaApp({
  // Resolved by @inertiajs/vite: app/frontend/pages/<Name>.vue
  pages: '../pages',

  layout: (name) => (PAGES_WITHOUT_LAYOUT.has(name) ? undefined : AppLayout),

  title: (title) => (title ? `${title} | ${APP_NAME}` : APP_NAME),

  serverHead: true,

  // Inertia injects <style> elements (progress bar, error dialog); the CSP
  // allows them through the nonce Rails renders in <meta name="csp-nonce">.
  nonce: document.querySelector<HTMLMetaElement>('meta[name="csp-nonce"]')?.content,

  // The progress bar replaces the loading skeletons of sandbox-nextjs.
  progress: { color: '#7466d9' },

  defaults: {
    form: {
      forceIndicesArrayFormatInFormData: false,
      withAllErrors: true,
    },
    visitOptions: () => {
      return { queryStringArrayFormat: 'brackets' }
    },
  },
})
