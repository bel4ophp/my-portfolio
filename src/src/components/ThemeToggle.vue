<script setup>
import { ref, onMounted } from 'vue'

const isDark = ref(false)

// index.html already set data-theme before first paint; read it back rather than
// recomputing, so the control can never disagree with what is actually rendered.
onMounted(() => {
  isDark.value = document.documentElement.getAttribute('data-theme') === 'dark'
})

function toggle() {
  isDark.value = !isDark.value
  const theme = isDark.value ? 'dark' : 'lemonade'
  document.documentElement.setAttribute('data-theme', theme)
  try {
    localStorage.setItem('theme', theme)
  } catch (e) {
    // Private mode / storage disabled: the theme still applies for this page view.
  }
}
</script>

<template>
  <!--
    daisyUI `swap` on a real checkbox: keyboard operable and announced as a toggle.
    aria-label carries the accessible name because the icons are decorative.
  -->
  <label class="swap swap-rotate btn btn-ghost btn-circle">
    <input
      type="checkbox"
      :checked="isDark"
      :aria-label="isDark ? 'Switch to light theme' : 'Switch to dark theme'"
      @change="toggle"
    />

    <svg
      class="swap-off h-5 w-5 fill-current"
      xmlns="http://www.w3.org/2000/svg"
      viewBox="0 0 24 24"
      aria-hidden="true"
    >
      <path
        d="M5.64 17l-.71.71a1 1 0 0 0 1.41 1.41l.71-.71A1 1 0 0 0 5.64 17zM5 12a1 1 0 0 0-1-1H3a1 1 0 0 0 0 2h1a1 1 0 0 0 1-1zm7-7a1 1 0 0 0 1-1V3a1 1 0 0 0-2 0v1a1 1 0 0 0 1 1zM5.64 7.05a1 1 0 0 0 .71.29 1 1 0 0 0 .7-.29 1 1 0 0 0 0-1.41l-.7-.71a1 1 0 0 0-1.42 1.42zM17 5.64a1 1 0 0 0 .71-.29l.71-.71a1 1 0 1 0-1.41-1.41l-.66.71a1 1 0 0 0 0 1.41 1 1 0 0 0 .65.29zM21 11h-1a1 1 0 0 0 0 2h1a1 1 0 0 0 0-2zm-9 8a1 1 0 0 0-1 1v1a1 1 0 0 0 2 0v-1a1 1 0 0 0-1-1zm5.36-2A1 1 0 0 0 17 18.36l.71.71a1 1 0 0 0 1.41-1.41zM12 6.5a5.5 5.5 0 1 0 5.5 5.5A5.51 5.51 0 0 0 12 6.5z"
      />
    </svg>

    <svg
      class="swap-on h-5 w-5 fill-current"
      xmlns="http://www.w3.org/2000/svg"
      viewBox="0 0 24 24"
      aria-hidden="true"
    >
      <path
        d="M21.64 13a1 1 0 0 0-1.05-.14 8.05 8.05 0 0 1-3.37.73 8.15 8.15 0 0 1-8.14-8.1 8.59 8.59 0 0 1 .25-2A1 1 0 0 0 8 2.36a10.14 10.14 0 1 0 14 11.69 1 1 0 0 0-.36-1.05z"
      />
    </svg>
  </label>
</template>