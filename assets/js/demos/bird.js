// The outlined bird behind the landing hero's card: the logo's
// curves (assets/images/logo.svg), see-through and in the colours of
// the card's current theme. A toy, not the logo:
//
// - It pops up from behind the card, then floats there, its swatches
//   swaying.
// - Clicking it makes it duck back down and shut its swatches, asks
//   the card for its next theme through an `fx-next-skin` event on
//   the hero (hero.js), and come up again.
// - Hovering shows a few of its Bézier handles. Drag one and the
//   curve follows; let go and it springs back.
//
// Each swatch is its own layer, as are the eye and the handles, and
// everything they do by themselves is a CSS transform on those. Redrawing a curve every frame would be
// simpler, but browsers draw a line's edge in steps of a fraction of a
// pixel, and a slow drift shows them; moving a drawn layer has none.
// The curves are only redrawn while a drag bends them, and the eye for
// a blink.
//
// The colours are `--bird-0` to `--bird-3` (tailwind.css). Reduced
// motion keeps the bird still and the handles draggable.

const NS = "http://www.w3.org/2000/svg";
// Degrees from one swatch to the next, and the whole bird's tilt.
const STEP = 29;
const TILT = -8;
// The drawing's box, as an SVG viewBox.
const [LEFT, TOP, WIDTH, HEIGHT] = [-108, -120, 170, 156];
// How far down, in the drawing's units, hides it behind the card.
const DOWN = 150;

// Each swatch is a closed loop of four cubic Béziers, as 12 points:
// point 3k is a node, with its handles on either side of it. The eye,
// the rivet every swatch turns on, is at 0,0.
const BODY = [
  [55, 4], [34, 0], [22.22, -22],
  [-2, -22], [-22, -22], [-60, -7],
  [-99, -34], [-90, 6], [-68, 27],
  [-30, 27], [8.06, 27], [20, 1],
];
const flame = (len) => [
  [1, -21], [-30, -21], [-63, -3],
  [-len, -34], [9 - len, 4], [29 - len, 23],
  [58 - len, 23], [94 - len, 23], [16, 17],
  [16, -2], [16, -13], [11, -21],
];
const SHAPES = [BODY, flame(100), flame(104), flame(107)];
// The nodes that show their handles: the body's tail and each flame's
// tip.
const GRIPS = [[0, 6], [1, 3], [2, 3], [3, 3]];

const reduced = window.matchMedia("(prefers-reduced-motion: reduce)");

const el = (name, attrs, parent) => {
  const node = document.createElementNS(NS, name);
  for (const [key, value] of Object.entries(attrs)) node.setAttribute(key, value);
  parent?.append(node);
  return node;
};

function rotate([x, y], degrees) {
  const a = (degrees * Math.PI) / 180;
  const c = Math.cos(a);
  const s = Math.sin(a);
  return [x * c - y * s, x * s + y * c];
}

// Moves `s` ({ x, v }) toward `target` as a spring.
function spring(s, target, stiffness, damping, dt) {
  s.v += ((target - s.x) * stiffness - s.v * damping) * dt;
  s.x += s.v * dt;
}

// What to call to stop the bird on each root. A navigation can morph
// the same root in place and empty it, which needs a fresh mount.
const running = new WeakMap();

function mount(root) {
  if (root.querySelector("svg") && running.has(root)) return;
  running.get(root)?.();
  running.set(root, stop);
  const hero = root.closest(".fx-hero");
  const listening = new AbortController();
  const { signal } = listening;

  // What floats up and down, and in it a layer for each swatch, back to
  // front: the last flame first, the body on top.
  const bird = document.createElement("div");
  bird.className = "fx-bird-float";
  root.replaceChildren(bird);
  const layer = () => el("svg", {
    class: "fx-bird-layer",
    viewBox: `${LEFT} ${TOP} ${WIDTH} ${HEIGHT}`,
    "aria-hidden": "true",
  }, bird);
  const swatches = [];
  for (let i = SHAPES.length - 1; i >= 0; i--) {
    const svg = layer();
    const path = el("path", { class: "fx-bird-swatch", style: `--c: var(--bird-${i})` }, svg);
    swatches[i] = { svg, path };
  }
  // Over all of them, the eye, then the handles.
  const eyeLayer = layer();
  const eye = el("ellipse", { class: "fx-bird-eye", rx: 7, ry: 7 }, eyeLayer);
  const svg = layer();

  // Every point's offset from where it belongs: what dragging moves.
  const offsets = SHAPES.map((shape) =>
    shape.map(() => ({ x: { x: 0, v: 0 }, y: { x: 0, v: 0 } })),
  );
  const card = hero?.querySelector("#hero-demo");
  const open = { x: reduced.matches ? 1 : 0, v: 0 };
  const duck = { x: reduced.matches ? 0 : DOWN, v: 0 };
  // Out of sight until there's a card to hide behind.
  let up = reduced.matches;
  if (!up) bird.style.visibility = "hidden";
  const lean = { x: 0, v: 0 };
  // How much it floats: less under the pointer, to keep the handles
  // easy to catch.
  const float = { x: 1, v: 0 };
  let floatTarget = 1;
  const look = { x: { x: 0, v: 0 }, y: { x: 0, v: 0 } };
  // Which swatches' curves need drawing: at first, all of them.
  const bent = SHAPES.map(() => true);
  let target = up ? 1 : 0;
  let leanTarget = 0;
  let gaze = [0, 0];
  let blink = 0;
  let nextBlink = 2.5;
  let time = 0;
  let drag = null;

  // Each swatch sways on its own beat, the body least.
  const sway = (i) =>
    reduced.matches ? 0 : Math.sin(time * 1.15 + i * 0.8) * (0.5 + i * 0.75);
  const angle = (i) => TILT + i * (STEP + lean.x) * open.x + sway(i);

  // Point `p` of swatch `i`, in the swatch's own frame.
  function local(i, p) {
    const [x, y] = SHAPES[i][p];
    const o = offsets[i][p];
    return [x + o.x.x, y + o.y.x];
  }
  const place = (i, p) => rotate(local(i, p), angle(i));

  // ---- Handles ----

  const handles = el("g", { class: "fx-bird-grips" }, svg);
  const grips = [];
  for (const [i, node] of GRIPS) {
    const sides = [(node + 11) % 12, (node + 1) % 12];
    for (const p of sides) {
      const line = el("line", { class: "fx-bird-line" }, handles);
      const dot = el("circle", { class: "fx-bird-dot", r: 1.9 }, handles);
      const hit = el("circle", { class: "fx-bird-hit", r: 6.5 }, handles);
      grips.push({ i, p, node, line, dot, hit });
    }
    const dot = el("rect", { class: "fx-bird-dot", width: 4.4, height: 4.4 }, handles);
    const hit = el("circle", { class: "fx-bird-hit", r: 6.5 }, handles);
    grips.push({ i, p: node, node, sides, dot, hit });
  }

  // The pointer, in swatch `i`'s frame.
  function locate(event, i) {
    const box = svg.getBoundingClientRect();
    const x = LEFT + ((event.clientX - box.left) / box.width) * WIDTH;
    const y = TOP + ((event.clientY - box.top) / box.height) * HEIGHT;
    return rotate([x, y], -angle(i));
  }

  function shift(i, p, dx, dy) {
    const o = offsets[i][p];
    bent[i] = true;
    o.x.x += dx;
    o.y.x += dy;
    o.x.v = o.y.v = 0;
  }

  for (const grip of grips) {
    grip.hit.addEventListener("pointerdown", (event) => {
      event.preventDefault();
      event.stopPropagation();
      grip.hit.setPointerCapture(event.pointerId);
      drag = { grip, at: locate(event, grip.i) };
      root.classList.add("is-dragging");
      start();
    });
    grip.hit.addEventListener("pointermove", (event) => {
      if (drag?.grip !== grip) return;
      const { i, p, sides } = grip;
      const at = locate(event, i);
      const dx = at[0] - drag.at[0];
      const dy = at[1] - drag.at[1];
      drag.at = at;
      shift(i, p, dx, dy);
      if (sides) {
        // A node takes its handles along.
        for (const side of sides) shift(i, side, dx, dy);
      }
      if (reduced.matches) draw();
    });
    const release = () => {
      if (drag?.grip !== grip) return;
      drag = null;
      root.classList.remove("is-dragging");
      if (reduced.matches) {
        for (const o of offsets.flat()) o.x.x = o.y.x = 0;
        bent.fill(true);
        draw();
      }
    };
    grip.hit.addEventListener("pointerup", release);
    grip.hit.addEventListener("pointercancel", release);
    // Letting go of a handle isn't a click on the bird.
    grip.hit.addEventListener("click", (event) => event.stopPropagation());
  }

  // ---- Clicks, the pointer, and the card's theme ----

  function flip() {
    hero?.dispatchEvent(new CustomEvent("fx-next-skin"));
    if (!up || reduced.matches) return;
    target = 0;
    setTimeout(() => {
      target = 1;
    }, 320);
  }
  root.addEventListener("click", flip, { signal });
  root.addEventListener("keydown", (event) => {
    if (event.key !== "Enter" && event.key !== " ") return;
    event.preventDefault();
    flip();
  }, { signal });

  root.addEventListener("pointerenter", () => (floatTarget = 0), { signal });
  root.addEventListener("pointerleave", () => (floatTarget = 1), { signal });

  const onMove = (event) => {
    const box = svg.getBoundingClientRect();
    const dx = event.clientX - (box.left + box.width * 0.63);
    const dy = event.clientY - (box.top + box.height * 0.77);
    const far = Math.hypot(dx, dy) || 1;
    const reach = Math.min(1, far / 60) * 2.4;
    gaze = [(dx / far) * reach, (dy / far) * reach];
    // The fan spreads as the pointer comes near.
    leanTarget = Math.max(0, 1 - far / 320) * 4;
  };
  hero?.addEventListener("pointermove", onMove, { signal });

  let skin = hero?.dataset.skin;
  const skins = new MutationObserver(() => {
    if (hero.dataset.skin === skin) return;
    skin = hero.dataset.skin;
    if (!reduced.matches) open.v += 1.6;
  });
  if (hero) skins.observe(hero, { attributes: true, attributeFilter: ["data-skin"] });

  // ---- Drawing ----

  const n = (v) => v.toFixed(2);

  function draw() {
    swatches.forEach(({ svg, path }, i) => {
      svg.style.transform = `rotate(${angle(i).toFixed(3)}deg)`;
      if (!bent[i]) return;
      const at = SHAPES[i].map((_, p) => local(i, p));
      let d = `M${n(at[0][0])} ${n(at[0][1])}`;
      for (let k = 0; k < 12; k += 3) {
        d += "C" + [at[k + 1], at[k + 2], at[(k + 3) % 12]]
          .map(([x, y]) => `${n(x)} ${n(y)}`)
          .join(" ");
      }
      path.setAttribute("d", d + "Z");
      bent[i] = offsets[i].some(({ x, y }) =>
        [x.x, x.v, y.x, y.v].some((value) => Math.abs(value) > 0.02),
      );
    });
    for (const { i, p, node, line, dot, hit } of grips) {
      const [x, y] = place(i, p);
      hit.setAttribute("cx", n(x));
      hit.setAttribute("cy", n(y));
      if (line) {
        const [nx, ny] = place(i, node);
        line.setAttribute("x1", n(nx));
        line.setAttribute("y1", n(ny));
        line.setAttribute("x2", n(x));
        line.setAttribute("y2", n(y));
        dot.setAttribute("cx", n(x));
        dot.setAttribute("cy", n(y));
      } else {
        dot.setAttribute("x", n(x - 2.2));
        dot.setAttribute("y", n(y - 2.2));
      }
    }
    // Only ever up from where it sits, so the eye stays clear of the
    // card.
    const bob = reduced.matches ? 0 : duck.x - (1 + Math.sin(time * 1.3)) * 4.5 * float.x;
    bird.style.transform = `translateY(${((bob / HEIGHT) * 100).toFixed(3)}%)`;
    const lookX = ((look.x.x / WIDTH) * 100).toFixed(3);
    const lookY = ((look.y.x / HEIGHT) * 100).toFixed(3);
    // Turned with the head, even while it's round: Firefox snaps a layer
    // that isn't turned to whole pixels, so it would jitter on the body.
    eyeLayer.style.transform =
      `translate(${lookX}%, ${lookY}%) rotate(${angle(0).toFixed(3)}deg)`;
    const ry = n(7 * (1 - blink * 0.88));
    if (eye.getAttribute("ry") !== ry) eye.setAttribute("ry", ry);
  }

  let frame = 0;
  let visible = true;
  let last = 0;

  function tick(now) {
    frame = 0;
    if (!svg.isConnected) return stop();
    let dt = Math.max(0, Math.min(0.05, (now - last) / 1000));
    last = now;
    time += dt;
    if (!up && (card?.firstElementChild || time > 4)) {
      up = true;
      target = 1;
      bird.style.visibility = "";
    }
    nextBlink -= dt;
    if (nextBlink < 0) nextBlink = 2.5 + Math.random() * 3.5;
    // A blink takes the last 0.16 s before the next one is due.
    blink = nextBlink < 0.16 ? Math.sin((nextBlink / 0.16) * Math.PI) : 0;
    // Two half steps, so a slow frame doesn't upset the springs.
    dt /= 2;
    for (let k = 0; k < 2; k++) {
      spring(open, target, target ? 120 : 420, target ? 11 : 34, dt);
      // Down fast, and back up with a bounce.
      spring(duck, target ? 0 : DOWN, target ? 90 : 160, target ? 11 : 24, dt);
      spring(float, drag ? 0 : floatTarget, 30, 11, dt);
      spring(lean, leanTarget, 60, 10, dt);
      spring(look.x, gaze[0], 120, 16, dt);
      spring(look.y, gaze[1], 120, 16, dt);
      offsets.forEach((points, i) =>
        points.forEach((o, p) => {
          if (drag && drag.grip.i === i && held(drag.grip, p)) return;
          spring(o.x, 0, 260, 9, dt);
          spring(o.y, 0, 260, 9, dt);
        }),
      );
    }
    draw();
    start();
  }
  // Whether a drag on `grip` holds point `p`: a handle itself, or a
  // node and both its handles.
  function held(grip, p) {
    return p === grip.p || (grip.sides?.includes(p) ?? false);
  }

  function start() {
    if (frame || reduced.matches || !visible || document.hidden) return;
    if (!last || performance.now() - last > 200) last = performance.now();
    frame = requestAnimationFrame(tick);
  }
  function stop() {
    if (frame) cancelAnimationFrame(frame);
    frame = 0;
    seen.disconnect();
    skins.disconnect();
    listening.abort();
  }

  const seen = new IntersectionObserver((entries) => {
    visible = entries.some((entry) => entry.isIntersecting);
    start();
  });
  seen.observe(root);
  document.addEventListener("visibilitychange", start, { signal });
  draw();
}

const mountAll = () => document.querySelectorAll(".fx-bird").forEach(mount);
mountAll();
document.addEventListener("tola:navigate", mountAll);
