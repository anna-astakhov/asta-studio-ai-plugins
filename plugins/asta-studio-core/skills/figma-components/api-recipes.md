# Figma Plugin API recipes for components

Reference for `figma-components`. Every call here was run against a live Figma file; items marked **Verified** are observed behaviour, not guesses. Load `figma-use` before any `use_figma` call.

## Verified API recipe - button with editable label, toggleable and swappable icon

```js
await figma.loadFontAsync({ family: 'Inter', style: 'Semi Bold' });

const btn = figma.createComponent();
btn.name = 'Type=Primary, Size=Medium';           // variant name from the start
btn.set({ layoutMode: 'HORIZONTAL', itemSpacing: 8, paddingLeft: 16, paddingRight: 16,
          paddingTop: 10, paddingBottom: 10, cornerRadius: 8 });
btn.primaryAxisAlignItems = 'CENTER';
btn.counterAxisAlignItems = 'CENTER';

const iconInst = arrowIconComponent.createInstance();   // an InstanceNode, not the component
iconInst.name = 'Icon';
btn.appendChild(iconInst);

const label = figma.createText();
label.fontName = { family: 'Inter', style: 'Semi Bold' };
label.characters = 'Button';
label.name = 'Label';
btn.appendChild(label);

btn.layoutSizingHorizontal = 'HUG';   // after children are appended
btn.layoutSizingVertical = 'HUG';

// Properties return KEYS like "Label#1:0" - capture them, never guess.
const pLabel = btn.addComponentProperty('Label', 'TEXT', 'Button');
const pShow  = btn.addComponentProperty('Show icon', 'BOOLEAN', true);
const pIcon  = btn.addComponentProperty('Icon', 'INSTANCE_SWAP', arrowIconComponent.id, {
  preferredValues: [
    { type: 'COMPONENT', key: plusIcon.key },
    { type: 'COMPONENT', key: checkIcon.key },
  ],
});

// A property that is not linked to a layer does NOTHING.
label.componentPropertyReferences = { characters: pLabel };
iconInst.componentPropertyReferences = { visible: pShow, mainComponent: pIcon };
```

**Verified facts:**

- `defaultValue` for INSTANCE_SWAP is the component's **node id** (`comp.id`), while
  `preferredValues` entries take the component's **key** (`comp.key`). Both work for local,
  unpublished components.
- Valid `componentPropertyReferences` keys: `characters` (TEXT node), `visible` (any node),
  `mainComponent` (INSTANCE node), `slotContentId` (slot / slot frame).
- Binding `visible` and `mainComponent` on the *same* icon instance is correct - that is how
  "hide the icon" and "change the icon" both land in the panel.

## Verified variant recipe

```js
const secondary = btn.clone();
secondary.name = 'Type=Secondary, Size=Medium';
secondary.fills = [...];                      // restyle only
const large = btn.clone();
large.name = 'Type=Primary, Size=Large';

const set = figma.combineAsVariants([btn, secondary, large], figma.currentPage);
set.name = 'Button';

// combineAsVariants stacks every child at (0,0) - lay them out or the set looks collapsed
set.children.forEach((c, i) => { c.x = 0; c.y = i * 80; });
let maxX = 0, maxY = 0;
for (const c of set.children) { maxX = Math.max(maxX, c.x + c.width); maxY = Math.max(maxY, c.y + c.height); }
set.resizeWithoutConstraints(maxX + 40, maxY + 40);
```

**Verified facts:**

- Add content properties to the base component **before** combining. `clone()` preserves
  both the property definitions and the child bindings, so every variant is wired for free.
- **Combining RE-KEYS the properties.** `Label#1:0` on the base becomes `Label#1:3` on the
  set, and Figma remaps the children automatically. Any key captured before
  `combineAsVariants` is dead afterwards - always re-read
  `set.componentPropertyDefinitions` before calling `setProperties`.
- Never read `componentPropertyDefinitions` from a variant child - it throws. Read it from
  the `COMPONENT_SET`, or from a `COMPONENT` whose parent is not a set.
- Variant axes are set by bare name: `inst.setProperties({ Type: 'Secondary' })`.
- `set.defaultVariant` gives the component to call `createInstance()` on.

## Verified slot recipe

`component.createSlot()` is real and creates the SlotNode **and** its SLOT component
property in one call - no manual wiring:

```js
const content = card.createSlot();
content.name = 'Content';
content.layoutMode = 'VERTICAL';          // GRID is not allowed on a slot
content.layoutSizingHorizontal = 'FILL';
content.layoutSizingVertical = 'HUG';     // so the card grows around dropped content

const actions = card.createSlot();
actions.name = 'Actions';
actions.layoutMode = 'HORIZONTAL';
actions.layoutWrap = 'WRAP';              // wrap needs FILL/FIXED width, never HUG
actions.itemSpacing = 8;
actions.counterAxisSpacing = 8;
actions.layoutSizingHorizontal = 'FILL';
actions.layoutSizingVertical = 'HUG';

// card.componentPropertyDefinitions now contains:
//   "Content#1:7": { type: 'SLOT', preferredValues: [] }
//   "Actions#1:8": { type: 'SLOT', preferredValues: [] }
// and each slot carries  componentPropertyReferences = { slotContentId: "<key>" }
```

Manual alternative when binding an existing frame:

```js
const key = component.addComponentProperty('Content', 'SLOT', '');
component.appendChild(slotFrame);                      // must be a direct child
slotFrame.componentPropertyReferences = { slotContentId: key };
```

Filling a slot in an instance - **append children, never `setProperties`**:

```js
const slot = inst.findAllWithCriteria({ types: ['SLOT'] }).find(s => s.name === 'Actions');
slot.appendChild(buttonSet.defaultVariant.createInstance());
```

**Verified restrictions:**

- `setProperties({ [slotKey]: ... })` throws. Slot content is appended, not assigned.
- `GRID` layoutMode is not allowed on a slot.
- ComponentNodes, widgets and stickies cannot be appended to a slot - append **instances**.
- A frame nested inside another slot cannot be bound to a slot property.
- `slotNode.resetSlot()` returns an instance's slot to its empty default.
- If a post-append edit throws "Internal Figma Error: Parent not found", re-find the child
  through `slot.children` and edit through the fresh handle.
