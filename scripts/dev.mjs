import { spawn } from 'node:child_process';
import fs from 'node:fs';
import path from 'node:path';
import { compileOpal, ensureRubyPath } from './opal-build.mjs';

compileOpal({ production: false });

const watchRoot = path.resolve('app/hyperstack');
let debounceTimer = null;
let compiling = false;

const watcher = fs.watch(watchRoot, { recursive: true }, (_eventType, filename) => {
  if (!filename || !filename.endsWith('.rb')) return;
  if (debounceTimer) clearTimeout(debounceTimer);
  debounceTimer = setTimeout(() => {
    if (compiling) return;
    compiling = true;
    try {
      console.log(`[opal] Detected change in ${filename}, recompiling...`);
      compileOpal({ production: false });
    } catch (err) {
      console.error('[opal] Recompile error:', err instanceof Error ? err.message : err);
    } finally {
      compiling = false;
    }
  }, 150);
});

const viteProc =
  process.platform === 'win32'
    ? spawn('cmd.exe', ['/d', '/s', '/c', 'npx.cmd', 'vite', '--host'], {
        stdio: 'inherit',
        env: ensureRubyPath(process.env),
      })
    : spawn('npx', ['vite', '--host'], {
        stdio: 'inherit',
        env: ensureRubyPath(process.env),
      });

function shutdown(signal) {
  watcher.close();
  if (debounceTimer) clearTimeout(debounceTimer);
  if (!viteProc.killed) {
    viteProc.kill(signal);
  }
}

process.on('SIGINT', () => shutdown('SIGINT'));
process.on('SIGTERM', () => shutdown('SIGTERM'));

viteProc.on('exit', (code) => {
  watcher.close();
  process.exit(code ?? 0);
});
