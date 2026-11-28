# Kilo Vite Production Configuration Template
# Generated for: {{projectName}}
# Date: {{configDate}}

import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';
import path from 'path';

export default defineConfig({
  base: './',
  root: path.resolve(__dirname, '..'),

  // === Mode & Environment ===
  mode: process.env.NODE_ENV || 'development',

  // === Plugins ===
  plugins: [react()],

  // === Build Optimization ===
  build: {
    // Minification: esbuild is faster and produces smaller bundles
    minify: 'esbuild',
    esbuild: {
      minify: true,
      keepNames: false,           // obfuscate function/variable names
      drop: ['console', 'debugger'],  // remove in production
    },
    // Code splitting: automatic route-based chunks + manual named chunks
    rollupOptions: {
      output: {
        manualChunks: {
          vendor: ['react', 'react-dom'],
          ui: ['@mui/material', '@emotion/react'],
          utils: ['lodash', 'dayjs'],
        },
        // Asset naming with content hashes
        assetFileNames: 'assets/[name]-[hash][extname]',
        chunkFileNames: 'assets/[name]-[hash].js',
        entryFileNames: 'assets/[name]-[hash].js',
      },
    },
    // Source map control: hidden for production (Sentry-compatible if needed)
    sourcemap: 'hidden',
    // Target modern browsers (avoid legacy polyfills)
    target: 'es2022',
    // Reduce bundle size
    minifyWhitespace: true,
    minifySyntax: true,
    // Split CSS into separate requests (already inlined critical)
    cssCodeSplit: true,
  },

  // === Dev Server ===
  server: {
    host: true,
    port: 3000,
    open: true,
    strictPort: false,
    proxy: {
      // Proxy API requests during development
      '/api': {
        target: 'https://api.example.com',
        changeOrigin: true,
        secure: true,
        configure: (server, options) => {
          server.setMaxLogLevel('warn');
        },
      },
    },
  },

  // === CSS ===
  css: {
    // Minify CSS in production
    minify: true,
    // Extract critical CSS inline (handled by build plugin)
    preprocessorOptions: {
      scss: {
        additionalData: '@import "src/styles/variables.scss";',
      },
    },
  },

  // === Environment Variables ===
  define: {
    'process.env.NODE_ENV': JSON.stringify(process.env.NODE_ENV || 'development'),
    'process.env.VITE_API_URL': JSON.stringify(process.env.VITE_API_URL || ''),
    'process.env.VITE_APP_NAME': JSON.stringify('{{projectName}}'),
  },

  // === Optimizations ===
  optimizeDeps: {
    include: ['react', 'react-dom', '@mui/material'],
    exclude: ['lodash', 'dayjs'], // tree-shake these
  },

  // === Experimental ===
  experimental: {
    // Future Vite features (opt-in)
    renderBuiltUrl: null,
  },
});