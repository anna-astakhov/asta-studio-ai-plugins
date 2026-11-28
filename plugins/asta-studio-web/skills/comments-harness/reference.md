# comments-harness reference

Details for `asta-studio-web:comments-harness`. Upstream docs land in the project at `comments-harness/docs/` (Ukrainian); `porting.md` is canonical when this file is unclear.

## Overlay copy-paste artifacts (check on every install)

**Before wiring it in, read `overlay/annotator.tsx`'s own header comment and
grep it for two things that are almost always specific to whatever project
comments-harness was last installed into, not to yours:**

- `import { useLocation } from 'react-router-dom'` — if the target project
  has no router (a single-page site, a static page, anything without
  `react-router-dom` installed), this import fails outright. Replace it with
  a tiny local hook that reads `window.location` and updates on `popstate`:

  ```jsx
  function useLocation() {
    const [loc, setLoc] = useState(() => ({
      pathname: window.location.pathname,
      search: window.location.search,
    }))
    useEffect(() => {
      const onChange = () =>
        setLoc({ pathname: window.location.pathname, search: window.location.search })
      window.addEventListener('popstate', onChange)
      return () => window.removeEventListener('popstate', onChange)
    }, [])
    return loc
  }
  ```

  If the project *does* use `react-router-dom`, leave the import as-is.

- `if (pathname === '/') return null` (search for `ProtoNav` in the comment
  above it) — this was a workaround for the *original* harness project's own
  layout (an index page at `/` that iframes the real content). It has nothing
  to do with your project. If your project's real content lives at `/` (true
  for most single-page sites), **delete this line** — otherwise the overlay
  silently refuses to mount anywhere and you'll spend a while looking for a
  bug that isn't there. If the project genuinely has a similar iframe-nav
  situation, keep the idea but match it to that project's actual route.

Both of these are copy-paste artifacts from whichever project the harness was
last vendored into. Check them on every install, not just the first one —
don't assume last time's fix carries over silently.

## The `claude` binary gotcha

`comments-harness/config.mjs` defaults the executor's command to the fixed
path `~/.local/bin/claude`, not to whatever `claude` resolves to in the
user's `PATH`. If their `claude` lives anywhere else — Homebrew
(`/opt/homebrew/bin/claude`), an npm global install, the official installer's
own directory — every note will fail silently with the executor exiting
with a small negative code (ENOENT surfacing as `-2`), and the note gets
kicked back to `pending` marked as "waiting on a human reply" (because the
failure message itself gets appended to the thread as the agent's last
word). The watchdog log
(`comments-harness/data/logs/watchdog.log` or wherever it's redirected)
will show the note being skipped over and over with no visible reason unless
you know to look for this.

Fix once, up front: resolve the real path and export it as `WATCHDOG_CLAUDE`
before the watchdog starts — this env var overrides the executor, the
triage classifier, and the consultant all at once (`config.mjs` reads it in
all three places). Bake this into whatever starts the watchdog rather than
relying on the user to remember it. See the start script in step 5.

## Start, stop and status scripts (macOS, or Linux without a user bus)

**Everywhere else (macOS, or Linux without a user bus)** — write three small
scripts (adapt paths/prefix to the project):

`scripts/harness-start.sh`:
```sh
#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
HARNESS="comments-harness"
LOG_DIR="$HARNESS/data/logs"
PID_FILE="$HARNESS/data/harness.pids"
mkdir -p "$LOG_DIR"
if [ -f "$PID_FILE" ]; then
  echo "Already running (found $PID_FILE). Run harness-stop.sh first."
  exit 1
fi
if [ -z "${WATCHDOG_CLAUDE:-}" ]; then
  if CLAUDE_BIN=$(command -v claude); then
    export WATCHDOG_CLAUDE="$CLAUDE_BIN"
  else
    echo "Couldn't find 'claude' in PATH. Run: WATCHDOG_CLAUDE=/path/to/claude ./scripts/harness-start.sh"
    exit 1
  fi
fi
echo "Executor: $WATCHDOG_CLAUDE"
start_one() { nohup node "$2" >> "$LOG_DIR/$1.log" 2>&1 & echo "$!"; }
NOTES_PID=$(start_one notes "$HARNESS/server/notes-server.mjs")
RATINGS_PID=$(start_one ratings "$HARNESS/server/fixlog-server.mjs")
WATCHDOG_PID=$(start_one watchdog "$HARNESS/watchdog/dispatcher.mjs")
printf 'notes=%s\nratings=%s\nwatchdog=%s\n' "$NOTES_PID" "$RATINGS_PID" "$WATCHDOG_PID" > "$PID_FILE"
sleep 1
curl -s localhost:4747/health && echo
curl -s localhost:4748/health && echo
```

`scripts/harness-stop.sh`: reads the pid file, `kill`s each pid still alive,
removes the pid file. `scripts/harness-status.sh`: just curls both
`/health` endpoints. Make all three executable (`chmod +x`).

Add npm scripts if the project has a `package.json`
(`harness:setup`, `harness:start`, `harness:stop`, `harness:status`) so the
user doesn't have to remember paths.

## End-to-end test note

4. Create one test note via the notes API directly (bypassing the UI) to
   confirm the full loop before trusting the click UI:
   ```sh
   curl -s -X POST localhost:4747/notes -H 'Content-Type: application/json' \
     -d '{"id":"'$(node -e 'console.log(crypto.randomUUID())')'","url":"http://localhost:PORT/","route":"/","selector":".test","fullPath":"body","tagName":"DIV","classes":"test","text":"","outerHTML":"<div></div>","components":[],"note":"test"}'
   curl -s localhost:4747/notes   # confirm it's there, then DELETE it by id
   ```

## Stuck notes

If a note gets stuck "waiting" after a failed run (the watchdog treats any
note whose last thread message came from the agent as "needs a human reply,"
even when that message was a crash report, not a real question), the fix is
for the user to type anything into that note's reply box and send it — that
puts a human message last in the thread again and makes the note eligible
for pickup.

## Framework notes

### Vite + React

The porting.md recipe, verified working:

`src/dev/annotator.local.jsx` (the bridge file — one line, never a copy):
```jsx
export { default } from '../../comments-harness/overlay/annotator'
```

In the app's root component:
```jsx
import { Suspense, lazy } from 'react'

const DEV_OVERLAYS = import.meta.env.DEV
  ? Object.values(import.meta.glob('./dev/*.local.jsx')).map((load) => lazy(load))
  : []

// ...below the routes/content:
{DEV_OVERLAYS.map((Overlay, i) => (
  <Suspense key={i} fallback={null}>
    <Overlay />
  </Suspense>
))}
```

The glob **must** stay lazy (`import.meta.glob`, not an eager static import)
— an eager import can't be tree-shaken because the overlay module has an
import-time side effect (it injects a `<style>` tag), and it would ship to
production. Confirm the eager-vs-lazy choice actually tree-shook by checking
step 7.3 above, not by reading the source.

Exclude the bridge file from git the same way the upstream repo does it —
`.git/info/exclude` (a line like `src/dev/*.local.jsx`), not `.gitignore` —
so the exclusion itself doesn't leak into a shared repo, matching the
convention `comments-harness` itself uses for its own copy of this file.

### Next.js (App Router)

No `import.meta.glob` in Next — mount conditionally instead. In the root
layout (`app/layout.tsx`), render the overlay directly guarded by
`process.env.NODE_ENV === 'development'`; Next's own dead-code elimination
strips the branch (and everything only reachable from it) in a production
build. Verify this the same way — grep the production build output.

### Plain HTML / no bundler at all

There's no "production build" to keep the overlay out of, so the safest
approach is to not ship the overlay's `<script>` tag from the same files at
all: serve it only from whatever local dev server the user runs (a second,
throwaway HTML entry point, or a dev-only include guarded by a hostname/port
check), and never from the files that get deployed. Read
`comments-harness/docs/porting.md`'s "Що не залежить від проєкту" section —
everything except the mount point is unchanged.

### Something else entirely

Read `comments-harness/docs/porting.md` in full before improvising — it has
a "Пастки, кожна оплачена" (traps, each already paid for) section covering
shadow-DOM CSS isolation, iframe double-mounting, and a few other things that
look like bugs in your integration but are actually documented, solved
problems.

