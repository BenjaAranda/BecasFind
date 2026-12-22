import { defineConfig, loadEnv, type Plugin } from 'vite'
import react from '@vitejs/plugin-react'
import tailwindcss from '@tailwindcss/vite'

// El navegador siempre usa el adaptador XHR de axios: el de fetch solo suma peso al bundle.
const axiosSoloXhr: Plugin = {
  name: 'axios-solo-xhr',
  apply: 'build',
  enforce: 'pre',
  resolveId(source, importer) {
    if (source === './fetch.js' && importer?.replaceAll('\\', '/').endsWith('/axios/lib/adapters/adapters.js')) {
      return '\0axios-sin-fetch'
    }
  },
  load: (id) => (id === '\0axios-sin-fetch' ? 'export const getFetch = undefined' : undefined),
}

export default defineConfig(({ command, mode }) => {
  if (command === 'build') {
    const apiOrigin = (process.env.VITE_API_URL ?? loadEnv(mode, process.cwd(), 'VITE_').VITE_API_URL ?? '').trim()
    let valid = false
    try {
      const url = new URL(apiOrigin)
      valid = ['http:', 'https:'].includes(url.protocol) && [url.origin, url.origin + '/'].includes(apiOrigin)
    } catch { /* Invalid or missing origin is rejected before producing a bundle. */ }
    // «/» = el API en el mismo dominio (previews de Vercel, vía api/proxy.js).
    if (apiOrigin === '/') valid = true
    if (!valid) throw new Error('Configurar VITE_API_URL con un origen HTTP(S) válido antes de compilar el frontend.')
  }
  return {
  plugins: [tailwindcss(), react(), axiosSoloXhr],
  server: {
    port: 5173,
    proxy: {
      '/api': {
        target: 'http://localhost:8080',
        changeOrigin: true,
      },
    },
  },
  }
})
