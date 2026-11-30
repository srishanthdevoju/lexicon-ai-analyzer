import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'
import tailwindcss from '@tailwindcss/vite'
import path from 'path'

export default defineConfig({
  plugins: [react(), tailwindcss()],
  resolve: {
    alias: {
      '@': path.resolve(__dirname, './src'),
    },
  },
  server: {
    proxy: {'/api': {target:'http://127.0.0.1:8000', rewrite:path=>path.replace(/^\/api/,''), configure(proxy){proxy.on('proxyReq', req=>{if(process.env.API_KEY)req.setHeader('X-API-Key',process.env.API_KEY)})}}},
    port: 5173,
    strictPort: true,
  },
})
