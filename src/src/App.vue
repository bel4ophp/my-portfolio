<script setup>
import Welcome from './components/Welcome.vue'
import ThemeToggle from './components/ThemeToggle.vue'

const sections = [
  { id: 'skills', label: 'Skills' },
  { id: 'experience', label: 'Experience' },
  { id: 'projects', label: 'Projects' },
  { id: 'contact', label: 'Contact' },
]

/*
 * An in-page anchor scrolls the viewport but leaves keyboard focus in the nav, so the
 * next Tab resumes from the nav instead of the section just jumped to. The href stays
 * on the element (deep links and no-JS still work); this only moves focus after the
 * native scroll. preventScroll avoids fighting that scroll.
 */
function focusSection(id) {
  requestAnimationFrame(() => {
    document.getElementById(id)?.focus({ preventScroll: true })
  })
}
</script>

<template>
  <a
    href="#main"
    class="btn btn-primary sr-only focus:not-sr-only focus:absolute focus:top-4 focus:left-4 focus:z-50"
  >
    Skip to content
  </a>

  <header class="bg-base-100/80 sticky top-0 z-40 backdrop-blur">
    <div class="mx-auto flex h-16 max-w-6xl items-center justify-between px-6">
      <!-- Monogram wordmark. aria-label spells it out; "A." alone reads as an initial. -->
      <a
        href="#intro"
        class="display text-2xl"
        aria-label="Aleksandar — back to top"
        @click="focusSection('intro')"
      >
        A.
      </a>

      <div class="flex items-center gap-6">
        <nav aria-label="Sections">
          <ul class="hidden items-center gap-8 sm:flex">
            <li v-for="section in sections" :key="section.id">
              <a
                :href="`#${section.id}`"
                class="hover:text-base-content focus-visible:outline-primary text-base-content/70 text-sm transition-colors focus-visible:outline-2 focus-visible:outline-offset-4"
                @click="focusSection(section.id)"
              >
                {{ section.label }}
              </a>
            </li>
          </ul>
        </nav>
        <ThemeToggle />
      </div>
    </div>
  </header>

  <main id="main" tabindex="-1">
    <Welcome />
  </main>

  <footer class="border-base-content/10 border-t">
    <div
      class="text-base-content/70 mx-auto flex max-w-6xl flex-wrap justify-between gap-4 px-6 py-10 text-sm"
    >
      <p>© {{ new Date().getFullYear() }} Aleksandar Vasilevski</p>
      <p>Built with Vue &amp; Tailwind</p>
    </div>
  </footer>
</template>