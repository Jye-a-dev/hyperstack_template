/// <reference types="vite/client" />

declare module '*/generated/react-runtime.js' {}
declare module '*/generated/hyperstack.js' {}

interface Window {
  __APP_ENV__?: import('./config/env').ClientEnv;
  ReactRailsUJS?: {
    mountComponents: () => void;
    unmountComponents: () => void;
  };
}
