import { ensureRubyPath, spawnWinSafeSync } from './opal-build.mjs';

const args = process.argv.slice(2);
if (args.length === 0) {
  console.error('Usage: node scripts/run-ruby-tool.mjs <tool> [args...]');
  process.exit(1);
}

const env = ensureRubyPath(process.env);
const result = spawnWinSafeSync('bundle', ['exec', ...args], {
  stdio: 'inherit',
  env,
});

process.exit(result.status ?? 1);
