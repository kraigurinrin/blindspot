#!/usr/bin/env node
import fs from 'node:fs';
import path from 'node:path';

const args = process.argv.slice(2);
const getArg = (flag) => {
  const idx = args.indexOf(flag);
  return idx !== -1 && idx + 1 < args.length ? args[idx + 1] : null;
};

const targetPath = getArg('--target');
const sourcePath = getArg('--source');
const dryRun = args.includes('--dry-run');
const removeMode = args.includes('--remove');

if (!targetPath || !sourcePath) {
  console.error('Usage: mcp_merge.mjs --target <path> --source <path> [--dry-run] [--remove]');
  process.exit(1);
}

const sourceJson = JSON.parse(fs.readFileSync(sourcePath, 'utf8'));
const sourceServers = sourceJson.mcpServers || {};

let targetJson = { mcpServers: {} };
if (fs.existsSync(targetPath)) {
  targetJson = JSON.parse(fs.readFileSync(targetPath, 'utf8'));
  if (!targetJson.mcpServers || typeof targetJson.mcpServers !== 'object') {
    targetJson.mcpServers = {};
  }
}

let changed = false;
if (removeMode) {
  for (const name of Object.keys(sourceServers)) {
    if (name in targetJson.mcpServers) {
      delete targetJson.mcpServers[name];
      changed = true;
      console.log(`[mcp_merge] Removed server: ${name}`);
    }
  }
} else {
  for (const [name, cfg] of Object.entries(sourceServers)) {
    if (!(name in targetJson.mcpServers)) {
      targetJson.mcpServers[name] = cfg;
      changed = true;
      console.log(`[mcp_merge] Added server: ${name}`);
    } else {
      console.log(`[mcp_merge] Preserved existing server: ${name}`);
    }
  }
}

if (dryRun) {
  console.log(`[mcp_merge] Dry-run: no changes written to ${targetPath}`);
  process.exit(0);
}

if (!changed) {
  console.log(`[mcp_merge] No changes needed for ${targetPath}`);
  process.exit(0);
}

fs.mkdirSync(path.dirname(targetPath), { recursive: true });
if (fs.existsSync(targetPath)) {
  fs.copyFileSync(targetPath, `${targetPath}.bak`);
}
const tmpPath = `${targetPath}.tmp.${process.pid}`;
fs.writeFileSync(tmpPath, JSON.stringify(targetJson, null, 2) + '\n', 'utf8');
fs.renameSync(tmpPath, targetPath);
console.log(`[mcp_merge] Updated ${targetPath}`);
