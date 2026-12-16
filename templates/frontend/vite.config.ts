import { defineConfig } from "vitest/config"
import civet from "@danielx/civet/vite"
import solid from "@solidjs/vite-plugin"
import civetConfig from "./civetconfig.json" with { type: "json" }

const backendTarget = process.env.BACKEND_URL || "http://127.0.0.1:4593"

const proxy = {
  "/items": {
    target: backendTarget,
    changeOrigin: false,
  },
}

export default defineConfig({
  server: {
    host: "127.0.0.1",
    port: 5173,
    strictPort: true,
    proxy,
  },
  preview: {
    host: "127.0.0.1",
    port: 4173,
    strictPort: true,
    proxy,
  },
  plugins: [
    civet({ ts: "preserve", parseOptions: civetConfig.parseOptions }),
    solid(),
  ],
  build: {
    target: ["es2020", "safari15"],
  },
  test: {
    environment: "happy-dom",
    include: ["tests/**/*.test.{civet,ts,tsx,js,jsx}"],
    setupFiles: ["tests/setup.ts"],
  },
})
