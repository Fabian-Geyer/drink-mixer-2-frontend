interface RuntimeConfig {
  backendUrl?: string
  adminPin?: string
}

declare global {
  interface Window {
    __COMA2_CONFIG__?: RuntimeConfig
  }
}

/**
 * Config injected by the Docker image at container start (see
 * docker/config.js.template) so the backend URL/PIN can be set per
 * deployment without rebuilding. Empty in native dev (public/config.js is a
 * no-op placeholder there).
 */
export function getRuntimeConfig(): RuntimeConfig {
  return window.__COMA2_CONFIG__ ?? {}
}
