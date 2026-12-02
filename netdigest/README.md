# netdigest daily job

A daily digest of API gateway, AI gateway, proxy and CDN news. Every morning a scheduled task in the Claude desktop app collects the news, writes the digest, emails it, publishes it to https://weidapan.com/netdigest and pushes everything to GitHub.

The code and digests live in the private repo `iykon/netdigest`; the web pages live in `iykon/weidapan.com`. This folder holds only what a new computer needs to run the job: `setup.sh` and the task prompt `scheduled-task.md`. No secrets are kept here (this repo is public).

## Set up a computer

1. **Tools**: Node.js 24 or newer, git, and the GitHub CLI signed in as `iykon` (`gh auth login`).

2. **Repos and packages**:
   ```bash
   bash ~/path/to/dotfile/netdigest/setup.sh
   ```
   It clones (or updates) `netdigest` and `weidapan.com` side by side in `~/workspace`, installs packages, lets git push through the gh login, and creates `netdigest/.env` from the template. Set `NETDIGEST_GIT_EMAIL=you@example.com` before running it to commit digests under a personal address. Run it again any time; it only fills in what's missing.

3. **Email settings** in `~/workspace/netdigest/.env` (never committed):
   - `SMTP_PASS`: a Cloudflare API token with the **Email Sending: Edit** permission (Cloudflare dashboard → API Tokens; one token per computer is easiest to revoke).
   - `MAIL_TO`: a *verified destination address* from Cloudflare Email Routing. On the free plan Cloudflare only delivers to those.
   - Test: `cd ~/workspace/netdigest && node send.ts digests/<any digest>.md`

4. **Claude desktop app**: sign in with the personal account, not a work one. In a terminal, `echo $ANTHROPIC_BASE_URL` must print nothing or `https://api.anthropic.com`; if it points at a work gateway, the run stops itself rather than bill the wrong account.

5. **Scheduled task**: in the Claude app (Code tab), open a session in `~/workspace/netdigest` and say:
   > Create a scheduled task `netdigest-daily`, every day at 7:00, with the prompt in `~/path/to/dotfile/netdigest/scheduled-task.md`.

   If the repos aren't in `~/workspace`, change the paths in the prompt first.

6. **Turn the task off on the old computer** (Claude app → Scheduled). Each run pulls first and skips when today's digest already exists, so two computers won't make two digests on different hours, but two running at the same minute could still both write one.

## Notes

- The app runs the task only while it's open. If the computer was off or the app closed at 7:00, it runs when the app next opens, and the collector looks back far enough to cover the gap.
- Manual run from any Claude session in `~/workspace/netdigest`: "run today". It follows `netdigest/CLAUDE.md`. If today's digest already exists it stops; say "make another one" to force a second.
- Tune what gets picked by editing `netdigest/preferences.md` (plain notes; every run reads it), and the sources in `netdigest/sources.ts`.
