import { CheckCircle2, createIcons, Layers, Plus } from 'lucide';
import { getClientEnv } from '@/config/env';
import { cn } from '@/utils/cn';
import './styles/main.css';

async function bootstrap(): Promise<void> {
  const env = getClientEnv();
  window.__APP_ENV__ = env;

  await import('./generated/react-runtime.js');

  // Standalone CSR mode: satisfy hyper-component's ReactRailsUJS import check without Rails.
  window.ReactRailsUJS ??= {
    mountComponents: () => {},
    unmountComponents: () => {},
  };

  await import('./generated/hyperstack.js');

  const rootElement = document.getElementById('app');
  if (rootElement) {
    rootElement.className = cn('min-h-screen');
  }

  createIcons({
    icons: {
      Layers,
      CheckCircle2,
      Plus,
    },
  });
}

void bootstrap();
