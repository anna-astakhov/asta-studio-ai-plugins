# Mobbin research

Reference for step 2 of `explore` when references come from Mobbin. Deliver only to chat or Figma.

## Scope first (multi-app or comparative requests)

Before any Mobbin call, ask with the question tool (at most 3 questions per call, in this order), skipping anything Anna's message already answers:

1. Goal: a quick benchmark, prep for a specific feature or redesign, or material to present.
2. Depth: quick scan (screens + captions) or full review (notes per screen + synthesis with recommendations).
3. Platform: iOS, Android or both.
4. Markets: which regions matter (decides which apps are relevant).
5. Screen or flow types to compare (onboarding, checkout, empty states, tracking...).
6. Brands: specific apps, or "pick a representative spread" (then one strong player per region, stated out loud).
7. Destination: chat or a Figma board.

A narrow single-app, single-screen lookup ("show me Revolut's onboarding") needs no questions: query and show inline.

For a comparison, build the query plan as one query per (app × screen type).

## Calling Mobbin well

Mobbin tools are gated behind third-party-MCP-app rules — if the user named "Mobbin" explicitly, call it directly. Otherwise go through `search_mcp_registry` → `suggest_connectors` per the standard MCP App flow.

- `search_flows` returns a full multi-screen journey (e.g. "booking a ride" = 15 screens). Use it when you want to show a **flow/sequence**, or when scoping out what a full journey looks like.
- `search_screens` returns individual best-matching screens. Use it when you want **one specific screen type** per app (e.g. "home screen with map and search bar") — this is the right tool for building an apples-to-apples comparison grid across competitors, since you control exactly what you're comparing.
- Always pass `platform` (`ios` or `android`) explicitly. Default to `ios` unless the user cares about Android specifically — Mobbin's iOS coverage is broader.
- Write queries as a **descriptive sentence naming the app + the screen's purpose + key visible elements**, not just a keyword. E.g. `"Bolt ride-hailing home screen with map, destination search bar and ride type options"` works much better than `"Bolt home"`.
- `limit`: 3–4 for a single screen type per app, 5+ for a flow/journey.

### Known gotcha: not every app is indexed

If you query an app Mobbin doesn't have (in testing: Ola, DiDi were not indexed), it silently falls back to semantically-similar results from **different apps** rather than erroring. **Always check the `app_name` field in the response against the app you asked for.** If it doesn't match:
- Don't retry the same query hoping for a different result — it's not indexed, not a bad query.
- Tell the user this app isn't available in Mobbin and either substitute a comparable competitor or drop it, rather than silently presenting the wrong app's screenshots as if they were the requested one.

### Two URLs per screen — don't confuse them

Every result has:
- `image_url` (`mobbin.com/api/mcp/short/...`) — a **session-scoped, short-lived** rendering URL. Good for inline chat rendering; not usable for automated embedding into Figma (the `use_figma` sandbox has no network access). Don't treat it as a permanent link either way.
- `mobbin_url` (`mobbin.com/screens/...` or `/flows/...`) — the **permanent** reference link. Always carry this alongside every screenshot as the citation/source, regardless of destination.

## Structuring a competitive analysis

For multi-app comparisons, organize **by screen-type/benchmark category**, not by app — i.e. "Booking screen: Uber, Bolt, Grab, Careem, ..." then "Trip tracking: Uber, Bolt, Careem, ..." This makes cross-app patterns visible at a glance, which is the actual point of a competitive analysis (a folder-per-app structure buries the comparison).

For each app card include: name + market/region, the screenshot, 2–4 short bullet observations (specific UI/UX patterns, not generic praise), and the `mobbin_url` source link.

Close with a **synthesis section**: cross-cutting patterns observed across all apps (what's now table-stakes vs. what's a genuine differentiator), and — if researching on behalf of a specific product/team — concrete, numbered recommendations tied back to the patterns observed.

## Delivering the output

### Figma — default for anything beyond a single lookup; cannot embed screenshots directly, use placeholders + manual paste

**This is a hard technical limitation, not a missing step.** The `use_figma` JS sandbox has no network access — both `figma.createImageAsync(url)` and plain `fetch()` throw `not supported` / `not defined`. Figma's `upload_assets` tool requires POSTing raw image bytes to `mcp.figma.com`, and there's no available path to get Mobbin's image bytes into that POST (observed in claude.ai, where the shell could not reach `mobbin.com` or `mcp.figma.com`). In Claude Code this path is untested: try one screenshot through `upload_assets` once; if it fails, use the placeholder board below and note the result in this file.

Don't attempt `createImageAsync`, `fetch`, or `upload_assets` with a Mobbin URL — it will fail. Instead: build the full board (titles, dashed-border placeholder rectangles sized for mobile screenshots, sticky notes with analysis, source links) and tell the user to drag the screenshot from the linked Mobbin page into each placeholder — takes seconds per card.

If the user pushes back on this or asks "why," give the short technical reason (sandbox has no outbound network access for arbitrary URLs) rather than re-attempting the blocked call.

Always load the `figma-use` skill before calling `use_figma`, per its own mandatory-prerequisite rule.

**Card script pattern** (one row of N competitors — batch one row per `use_figma` call, faster and keeps positions consistent):

```js
await figma.loadFontAsync({family:"Inter", style:"Bold"});
await figma.loadFontAsync({family:"Inter", style:"Regular"});

// IMPORTANT: StickyNode has NO .resize() method — this will throw
// "TypeError: node.resize: no such property 'resize' on STICKY node"
// Only set isWideWidth (boolean) for a wider default shape, then read
// back sticky.width / sticky.height (both readonly) to lay out whatever
// comes after it.
const stickyFont = figma.createSticky().text.fontName;
await figma.loadFontAsync(stickyFont);

function makeText(text, x, y, size, weight, width, color) {
  const t = figma.createText();
  t.fontName = {family:"Inter", style: weight};
  t.textAutoResize = 'HEIGHT';   // NOT the default 'WIDTH_AND_HEIGHT' — that
  t.resize(width, 10);           // ignores a fixed width and wraps every word
  t.characters = text;           // onto its own line. Set HEIGHT + resize BEFORE
  t.fontSize = size;             // assigning characters.
  t.x = x;
  t.y = y;
  if (color) t.fills = [{type:'SOLID', color}];
  return t;
}

const CARD_W = 300, GAP = 60, TITLE_Y = 210, RECT_Y = 270, RECT_W = 260, RECT_H = 560;

const cards = [
  {name:"AppName", market:"Region", notes:"• bullet one\n• bullet two\n• bullet three", url:"<mobbin_url>"},
  // ...
];

const created = [];
cards.forEach((c, i) => {
  const x = i * (CARD_W + GAP);

  const title = makeText(`${c.name}\n${c.market}`, x, TITLE_Y, 18, "Bold", CARD_W);
  created.push(title.id);

  const rect = figma.createRectangle();
  rect.name = `placeholder-${c.name}`;
  rect.resize(RECT_W, RECT_H);
  rect.x = x; rect.y = RECT_Y;
  rect.cornerRadius = 16;
  rect.fills = [{type:'SOLID', color:{r:0.93, g:0.93, b:0.95}}];
  rect.strokes = [{type:'SOLID', color:{r:0.7,g:0.7,b:0.75}}];
  rect.strokeWeight = 2;
  rect.dashPattern = [8,6];
  created.push(rect.id);

  const label = makeText("📎 Вставте скріншот\nз Mobbin сюди", x + 20, RECT_Y + RECT_H/2 - 30, 14, "Regular", RECT_W - 40, {r:0.55,g:0.55,b:0.6});
  created.push(label.id);

  const sticky = figma.createSticky();
  sticky.isWideWidth = true;
  sticky.text.fontName = stickyFont;
  sticky.text.characters = c.notes;
  sticky.x = x;
  sticky.y = RECT_Y + RECT_H + 30;
  created.push(sticky.id);

  const source = makeText(`Джерело: ${c.url}`, x, RECT_Y + RECT_H + 30 + sticky.height + 20, 10, "Regular", CARD_W, {r:0.5,g:0.5,b:0.5});
  created.push(source.id);
});

return {createdNodeIds: created};
```

Layout notes:
- Position each row's `TITLE_Y`/`RECT_Y` well below the previous row's bottom (sticky height varies with text length — read `sticky.height` after creation rather than assuming a fixed number).
- New top-level nodes default to (0,0) — always compute explicit `x`/`y`, never leave nodes at origin if other content exists.
- After building placeholders, tell the user explicitly: open each `mobbin_url`, drag/screenshot the image, drop it into the matching dashed rectangle. Mention this takes seconds per card so it doesn't read as a bigger chore than it is.

### Chat / inline — default for single lookups

Just call the Mobbin tool; images render inline automatically. No extra packaging needed.

## Copyright

Mobbin screenshots are real, copyrighted product UI. Treat them the same as any other visual reference: fine to use for internal competitive analysis/benchmarking with attribution (the `mobbin_url`), but don't reproduce app copy/marketing text verbatim beyond what's naturally visible in the screenshot itself, and don't present the analysis as anything other than internal research.
