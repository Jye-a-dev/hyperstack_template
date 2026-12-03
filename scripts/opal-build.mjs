import { spawnSync } from 'node:child_process';
import fs from 'node:fs';
import path from 'node:path';

export function ensureRubyPath(env = process.env) {
  const nextEnv = { ...env };
  if (process.platform === 'win32') {
    const rubyBin = 'C:\\Ruby33-x64\\bin';
    const currentPath = nextEnv.Path ?? nextEnv.PATH ?? '';
    if (fs.existsSync(rubyBin) && !currentPath.toLowerCase().includes(rubyBin.toLowerCase())) {
      const updated = `${rubyBin};${currentPath}`;
      nextEnv.Path = updated;
      nextEnv.PATH = updated;
    }
  }
  return nextEnv;
}

export function spawnWinSafeSync(cmd, args, options = {}) {
  if (process.platform === 'win32') {
    return spawnSync('cmd.exe', ['/d', '/s', '/c', cmd, ...args], options);
  }
  return spawnSync(cmd, args, options);
}

export function compileOpal({ production = false } = {}) {
  const env = ensureRubyPath();
  if (production) {
    env.NODE_ENV = 'production';
  }
  const result = spawnWinSafeSync('bundle', ['exec', 'ruby', 'scripts/compile_opal.rb'], {
    stdio: 'inherit',
    env,
  });
  if (result.status !== 0) {
    throw new Error(`Opal compilation failed with exit code ${result.status ?? 1}`);
  }
}

const isDirectRun =
  process.argv[1] &&
  path.resolve(process.argv[1]) ===
    path.resolve(new URL(import.meta.url).pathname.replace(/^\/([A-Za-z]:)/, '$1'));

if (isDirectRun) {
  compileOpal({ production: process.argv.includes('--production') });
}
