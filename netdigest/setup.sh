#!/usr/bin/env bash
# Sets up the netdigest daily job on this computer. Safe to run again.
#   bash setup.sh                     (repos go into ~/workspace)
#   WORKSPACE=~/code bash setup.sh    (somewhere else; then edit the paths in scheduled-task.md to match)
set -euo pipefail

WORKSPACE="${WORKSPACE:-$HOME/workspace}"
HERE="$(cd "$(dirname "$0")" && pwd)"

need() { command -v "$1" >/dev/null || { echo "Missing $1: $2"; exit 1; }; }
need git "install Xcode command line tools or git"
need gh "brew install gh"
need node "install Node.js 24 or newer (brew install node)"
node -e 'process.exit(+process.versions.node.split(".")[0] >= 24 ? 0 : 1)' || { echo "Node.js 24+ needed (it runs .ts files directly); found $(node -v)"; exit 1; }
gh auth status >/dev/null 2>&1 || { echo "Run: gh auth login   (as iykon), then run this again"; exit 1; }
gh auth setup-git   # lets git push over HTTPS with the gh login, so no SSH key is needed

mkdir -p "$WORKSPACE"
for repo in netdigest weidapan.com; do
  if [ -d "$WORKSPACE/$repo/.git" ]; then
    git -C "$WORKSPACE/$repo" pull --ff-only --quiet && echo "Updated $WORKSPACE/$repo"
  else
    gh repo clone "iykon/$repo" "$WORKSPACE/$repo" -- --quiet && echo "Cloned $WORKSPACE/$repo"
  fi
done

(cd "$WORKSPACE/netdigest" && npm install --silent)

if [ -n "${NETDIGEST_GIT_EMAIL:-}" ]; then
  git -C "$WORKSPACE/netdigest" config user.email "$NETDIGEST_GIT_EMAIL"
fi

ENV_FILE="$WORKSPACE/netdigest/.env"
if [ ! -f "$ENV_FILE" ]; then
  cp "$WORKSPACE/netdigest/.env.example" "$ENV_FILE"
  chmod 600 "$ENV_FILE"
  echo "Created $ENV_FILE: fill in SMTP_PASS and MAIL_TO (see README step 3)."
fi
grep -q '^SMTP_PASS=.\+' "$ENV_FILE" || echo "!! $ENV_FILE has no SMTP_PASS yet: email will fail until you add it."

echo
echo "Done. Remaining steps (README): fill .env if needed, then create the Claude app scheduled task from:"
echo "  $HERE/scheduled-task.md"
