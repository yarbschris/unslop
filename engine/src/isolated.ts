/**
 * Isolated-world bundle entry (WKContentWorld "Unslop"). Wrapped by native
 * exactly like page.ts. `window` here is the isolated world's global object, so
 * `Unslop` is visible to native (evaluateJavaScript in this world), not to the page.
 */
import { startIsolated, type PublicApi } from "./core/engine";
import type { EngineConfig } from "./core/types";

declare const __UNSLOP_CONFIG__: EngineConfig | undefined;

declare global {
  interface Window {
    Unslop?: PublicApi | null;
  }
}

(() => {
  if (window.top !== window) return;
  if ("Unslop" in window) return; // already running
  if (typeof __UNSLOP_CONFIG__ === "undefined") return;
  const api = startIsolated(__UNSLOP_CONFIG__);
  Object.defineProperty(window, "Unslop", { value: api, writable: false, configurable: false });
})();
