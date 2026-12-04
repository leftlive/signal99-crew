#!/bin/sh
# Build this plugin with the pinned public SIGNAL-99 core.
set -eu

plugin=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
revision=$(cat "$plugin/SIGNAL99_SOURCE_REVISION")
version=$(node -p 'require(process.argv[1]).version' "$plugin/crew-app/app.json")
required_node=$(cat "$plugin/.nvmrc")
if [ "$(node -p 'process.versions.node')" != "$required_node" ]; then
    echo "Use Node.js $required_node to build SIGNAL-99 Crew." >&2
    exit 1
fi

output=${1:-"$plugin/dist"}
mkdir -p "$output"
output=$(CDPATH= cd -- "$output" && pwd)
if [ -e "$output/signal99" ] || [ -e "$output/signal99-crew.tar.gz" ]; then
    echo "Choose a fresh output directory." >&2
    exit 1
fi

manifest=${SIGNAL99_RELEASE_MANIFEST:-}
if [ -n "$manifest" ]; then
    manifest=$(node -p 'require("node:path").resolve(process.argv[1])' "$manifest")
    node - "$manifest" "$revision" "$version" <<'JS'
const fs = require("node:fs");
const [manifest, revision, version] = process.argv.slice(2);
const metadata = JSON.parse(fs.readFileSync(manifest, "utf8"));
if (metadata.revision !== revision || metadata.version !== version || metadata.candidate) {
  throw new Error("Use the public release manifest for the pinned core version and revision.");
}
JS
fi

scratch=$(mktemp -d "${TMPDIR:-/tmp}/signal99-crew-build.XXXXXX")
trap 'rm -rf "$scratch"' EXIT
git -C "$scratch" init -q
git -C "$scratch" fetch --no-tags --depth=1 https://github.com/leftlive/signal99.git "$revision"
test "$(git -C "$scratch" rev-parse FETCH_HEAD)" = "$revision"
git -C "$scratch" archive --output="$scratch/source.tar" "$revision" \
    LICENSE package.json package-lock.json apps/server apps/web packages skills/signal99 \
    scripts/fixtures/kiro-acp.mjs scripts/audit-release.mjs
tar -xf "$scratch/source.tar" -C "$scratch"
cp -R "$plugin/crew-app" "$scratch/crew-app"
(
    cd "$scratch"
    npm ci
    npm run build --workspaces
    SIGNAL99_RELEASE_MANIFEST="$manifest" npm run build:crew
    node crew-app/smoke.mjs
)

cp -R "$scratch/crew-app/dist/dan-prototype/signal99" "$output/signal99"
tar -czf "$output/signal99-crew.tar.gz" -C "$output" signal99
node "$scratch/scripts/audit-release.mjs" "$output/signal99-crew.tar.gz"
node --input-type=module - "$output" <<'JS'
import { createHash } from "node:crypto";
import { readFileSync, writeFileSync } from "node:fs";
import { join } from "node:path";
const output = process.argv[2];
const name = "signal99-crew.tar.gz";
const digest = createHash("sha256").update(readFileSync(join(output, name))).digest("hex");
writeFileSync(join(output, "SHA256SUMS"), `${digest}  ${name}\n`);
JS
printf '%s\n' "$output/signal99" "$output/signal99-crew.tar.gz" "$output/SHA256SUMS"
