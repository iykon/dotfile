Make today's network/gateway news digest, email it, publish it on weidapan.com, and back it up to GitHub. Work in ~/workspace/netdigest (use `cd ~/workspace/netdigest` in each command, or full paths).

0. Safety check: run `echo $ANTHROPIC_BASE_URL`. If it is set to anything other than https://api.anthropic.com (for example a work AI gateway), stop and report that, without collecting, sending, publishing or pushing anything. Never use `claude -p`.

1. Sync first: `git -C ~/workspace/netdigest pull --ff-only` and `git -C ~/workspace/weidapan.com pull --ff-only` (another computer may have run already). If a pull fails, report it and stop.

2. Read ~/workspace/netdigest/CLAUDE.md and follow its "Making the digest" steps exactly:
   - Look at the newest file in digests/. If it is dated more than 2 days before today, run `node run.ts --hours N` with N = (days since that date + 1) × 24; otherwise `node run.ts`.
   - If it prints `SKIP:` (today's digest already exists), stop: do nothing else and report "already done today". Never use `--force` in this scheduled run.
   - If it reports 0 new items, stop: write no digest, mark nothing, send nothing, publish nothing, commit nothing, and report "no new items".
   - Read prompt.md and preferences.md and write the digest as prompt.md describes (at most 8 WebFetch calls; never invent facts; drop posts whose page shows they are more than a week old; general security news and CVE coverage are out of scope, security releases of tracked projects stay in).
   - After the digest file is written, run `node run.ts --mark-seen`.

3. Email it: `node send.ts digests/<the file you just wrote>.md`. It sends through Cloudflare Email Sending to the MAIL_TO address in .env (do not print or edit .env; it holds a token). If it fails, do not retry more than once; report the error and carry on with the next steps.

4. Publish it: `node publish.ts digests/<the file you just wrote>.md`. This copies the file into ~/workspace/weidapan.com/content/netdigest/, commits only that file and pushes, and Cloudflare Pages rebuilds https://weidapan.com/netdigest. Do not edit, stage or commit anything else in the weidapan.com repo. If it fails (for example the pull can't fast-forward or the push is rejected), do not force-push, rebase or reset; report the error and carry on.

5. Back it up: in netdigest, `git add digests/ state/seen.json`, then `git commit -m "Digest YYYY-MM-DD"` (today's date), then `git push`. Stage only those paths; never stage .env or use `git add -A`. If the push fails, do not force-push, rebase or change remotes; report the error and leave the commit in place for the next run.

6. Finish with a short report: the digest path, the top-story headlines, whether the email was sent, whether it was published (with the weidapan.com URL), whether the netdigest push succeeded, and any failed sources or fetches.
