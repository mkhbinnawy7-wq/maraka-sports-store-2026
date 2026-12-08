import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

// base './' يجعل المسارات نسبية، فيعمل الموقع على GitHub Pages وCloudflare وغيرها
export default defineConfig({ base: './', plugins: [react()] })
