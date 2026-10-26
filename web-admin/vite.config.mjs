import {defineConfig} from 'vite';
import react from '@vitejs/plugin-react';
import tailwindcss from '@tailwindcss/vite';

export default defineConfig({
  plugins: [react(), tailwindcss()],
  server: {host: '127.0.0.1', proxy: {
    // Keep the browser Origin/cookie/CSRF contract. The target is loopback development only.
    '/api/v1': {target: process.env.DEV_BACKEND_URL ?? 'http://127.0.0.1:8000', changeOrigin: false, ws: true},
  }},
  preview: {host: '127.0.0.1'},
});
