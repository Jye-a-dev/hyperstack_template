import { compileOpal, ensureRubyPath, spawnWinSafeSync } from './opal-build.mjs';

function runStep(cmd, args, env) {
  const result = spawnWinSafeSync(cmd, args, {
    stdio: 'inherit',
    env,
  });
  if (result.status !== 0) {
    process.exit(result.status ?? 1);
  }
}

const env = ensureRubyPath(process.env);
compileOpal({ production: true });

const npxCmd = process.platform === 'win32' ? 'npx.cmd' : 'npx';
runStep(npxCmd, ['tsc', '--noEmit'], env);
runStep(npxCmd, ['vite', 'build'], env);
