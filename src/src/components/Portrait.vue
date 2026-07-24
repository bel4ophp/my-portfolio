<script setup>
/*
 * Four finished portraits: one per theme, per breakpoint. No filters — each is already
 * graded to match its theme (light shirt on light grey, dark shirt on near-black), so
 * any CSS treatment here would redo work that is already done.
 *
 * These are CSS backgrounds rather than <img>, which is what lets one mechanism decide
 * both axes. A background is only requested when its rule actually wins the cascade and
 * the element renders, so the breakpoint media query below genuinely prevents the
 * download of the art for the other breakpoint — two files fetched per page load, never
 * four. (An <img> gets no such benefit: hiding one with `display: none` still downloads
 * it. That asymmetry is the whole reason this is not markup.)
 *
 * Safe as a background because the portrait is decorative — the h1 alongside already
 * names him, so an alt would only repeat it. If it ever has to carry meaning, this has
 * to go back to <img>, since a background cannot have alt text.
 *
 * Both themes are rendered and CSS picks which is opaque, rather than swapping one URL.
 * Swapping would mean the other file starts downloading at the moment the user toggles,
 * leaving a visible gap on first switch; the second file is worth spending to make the
 * toggle instant.
 *
 * There is no intrinsic size to reserve the box with, so the aspect ratio set on the
 * wrapper in Welcome.vue is the only thing preventing a layout shift. It is load-bearing
 * — if the art's proportions change, it has to change with them.
 */
</script>

<template>
  <div class="portrait-frame h-full w-full">
    <div class="portrait-layer portrait-light"></div>
    <div class="portrait-layer portrait-dark"></div>
  </div>
</template>

<!--
  Deliberately NOT scoped.

  `:global([data-theme='dark']) .foo` inside a scoped block miscompiles: Vue drops the
  descendant class and emits a bare `[data-theme=dark] { ... }`, which targets the <html>
  element itself. That silently broke the swap, and briefly applied `display: none` to the
  root — the page only rendered because a later rule happened to override it.

  The theme lives on <html>, outside this component, so these rules have to be global
  anyway. Class names are namespaced to keep the leak harmless.
-->
<style>
/*
 * Feathered edges, so the portrait dissolves into the page instead of ending on four
 * hard lines. Masked on the frame rather than each <img>, so the two themes share one
 * rule and can never drift apart.
 *
 * A mask, not `filter: blur()`: blur softens the subject along with the edge, and the
 * blurred rectangle still has a boundary — just a fuzzy one. Fading alpha to zero lets
 * the page background through, which is what actually removes the edge. It also costs
 * nothing at paint time compared to a large blur radius.
 *
 * Two linear gradients composited with `intersect` rather than one radial: on a box this
 * tall a radial ellipse feathers the long sides and the short ones by wildly different
 * amounts, and eats the corners. Crossed linears give an even band on every edge at any
 * aspect ratio, which matters because this box is 3/4 on mobile and roughly 0.6 on lg.
 *
 * The four distances are custom properties because the right amount is a judgement call
 * against the real image — tune them here, they are the only knobs.
 */
.portrait-frame {
  /* Containing block for the two absolutely-positioned layers. Without it they escape to
     the nearest positioned ancestor and the portrait vanishes. */
  position: relative;

  /* Top stays tightest: the images are anchored to the top and the head sits near that
     edge, so a deep fade here washes out hair before it softens anything worth softening. */
  --fade-top: 1.5rem;
  --fade-side: 2.5rem;
  --fade-bottom: 5rem;

  -webkit-mask-image: linear-gradient(
      to bottom,
      transparent 0,
      #000 var(--fade-top),
      #000 calc(100% - var(--fade-bottom)),
      transparent 100%
    ),
    linear-gradient(
      to right,
      transparent 0,
      #000 var(--fade-side),
      #000 calc(100% - var(--fade-side)),
      transparent 100%
    );
  mask-image: linear-gradient(
      to bottom,
      transparent 0,
      #000 var(--fade-top),
      #000 calc(100% - var(--fade-bottom)),
      transparent 100%
    ),
    linear-gradient(
      to right,
      transparent 0,
      #000 var(--fade-side),
      #000 calc(100% - var(--fade-side)),
      transparent 100%
    );

  /* Safari understands only the older webkit keyword set; `source-in` is its `intersect`.
     Both are declared, standard last, so each engine takes the one it knows. */
  -webkit-mask-composite: source-in;
  mask-composite: intersect;
}

/*
 * Below lg the crossed-linear feather is replaced by a single elliptical one, so the card
 * dissolves into an oval rather than a soft-edged rectangle. This is the case the base
 * rule's comment rules out at lg — a radial ellipse distorts on that very tall 0.35 box —
 * but the mobile box is a near-square 3/4 and the art (632x862, ~0.73) already carries an
 * oval vignette, so an inscribed ellipse lines up with it instead of fighting it.
 *
 * `closest-side` puts the 100% stop at the midpoint of each side, so the corners sit beyond
 * it and mask fully to transparent — that is what makes the shape read as an oval and not a
 * rectangle. One mask layer, so the base rule's intersect compositing is a no-op here.
 *
 * 64rem matches the card breakpoint in Welcome.vue and the art breakpoint below; from lg up
 * the box fills the column and the crossed-linear feather returns.
 */
@media (max-width: 63.999rem) {
  .portrait-frame {
    --oval-solid: 80%;
    --oval-edge:  100%;
    -webkit-mask-image: radial-gradient(
      ellipse closest-side at center,
      #000 var(--oval-solid),
      transparent var(--oval-edge)
    );
    mask-image: radial-gradient(
      ellipse closest-side at center,
      #000 var(--oval-solid),
      transparent var(--oval-edge)
    );
  }
}

/* Stacked, so both themes occupy the same box and neither reserves space of its own. */
.portrait-layer {
  position: absolute;
  inset: 0;
  background-repeat: no-repeat;
  background-size: cover;

  /* The head sits near the top of every crop, so anchor there — centring would cut it
     off first whenever the box is shorter than the art. */
  background-position: top center;
}

/*
 * `cover` at every width, deliberately. Above 90rem the wrapper in Welcome.vue carries the
 * desktop art's own 527/1492 ratio, so `cover` has nothing to crop and the whole portrait
 * shows; below it the box is a deliberately shorter card and `cover` does the cropping.
 * One declaration covers both because the box shape, not the fill mode, is what decides
 * how much of the figure is visible.
 *
 * The one wrinkle: the two desktop files are 527 and 519 wide against the same height, and
 * the box can only carry one ratio, so the dark portrait loses ~1.6% off the bottom. That
 * is 19px inside a 5rem bottom fade, so it lands in the feather. Re-exporting both at one
 * width would remove it properly.
 */

/*
 * Mobile art is the unconditional value and the lg art overrides it, so the cascade
 * resolves exactly one URL per layer and only that file is fetched. Written as an
 * override rather than two mutually exclusive queries for that reason — a `max-width`
 * pair would leave a half-pixel gap between them at some zoom levels.
 *
 * 64rem is Tailwind's `lg`, and it is the *art* breakpoint only — mobile and tablet get
 * the mobile pair, laptop and up get the desktop pair. It is mirrored in the preload media
 * queries in index.html and the two have to move together. Note this is NOT the layout
 * breakpoint: the box shape changes at 90rem, independently, in Welcome.vue.
 */
.portrait-light {
  background-image: url("/mobile-light.webp");
}

.portrait-dark {
  background-image: url("/mobile-dark.webp");
}

@media (min-width: 64rem) {
  .portrait-light {
    background-image: url("/portrait.webp");
  }

  .portrait-dark {
    background-image: url("/portrait-dark.webp");
  }
}

/*
 * Theme swaps on opacity, not display. `display: none` would stop the hidden layer's
 * background being fetched at all, which is exactly the gap-on-first-toggle this
 * component is built to avoid. An opacity-0 element still renders, so it still loads.
 */
.portrait-dark {
  opacity: 0;
}

[data-theme="dark"] .portrait-light {
  opacity: 0;
}

[data-theme="dark"] .portrait-dark {
  opacity: 1;
}

/* Cross-fade comes free from the stack. Gated: a theme toggle is a deliberate action and
   the fade is decorative, so anyone asking for less motion gets the instant swap. */
@media (prefers-reduced-motion: no-preference) {
  .portrait-layer {
    transition: opacity 300ms ease;
  }
}
</style>
