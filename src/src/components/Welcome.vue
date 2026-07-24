<script setup>
import Portrait from './Portrait.vue'

const skills = [
  {
    group: 'Backend',
    items: ['PHP', 'Laravel', 'Eloquent ORM', 'MySQL', 'PostgreSQL', 'Redis', 'REST APIs'],
  },
  { group: 'Frontend', items: ['Vue.js', 'TypeScript', 'JavaScript', 'Vite', 'Tailwind CSS'] },
  {
    group: 'Infrastructure & DevOps',
    items: [
      'Docker',
      'CI/CD — GitHub Actions',
      'AWS',
      'DigitalOcean',
      'Laravel Forge',
      'VPS provisioning',
      'Nginx',
      'Linux',
      'Infrastructure as Code',
      'Git',
    ],
  },
  { group: 'Ways of working', items: ['Agile / Scrum', 'Code review', 'PHPUnit', 'Service-repository'] },
]

/*
 * Personal work, kept separate from the employment history below. One entry today; the
 * shape is a list so it grows without a rewrite.
 *
 * No <details> here, unlike Experience — a single project hidden behind a disclosure reads
 * as an empty section, and there is no long list to compress yet.
 */
const projects = [
  {
    id: 'portfolio',
    name: 'This site - claude summary',
    context: 'bel4o.dev',
    summary: [
      'Built as a single-page Vue 3 app with Vite, Tailwind CSS, and daisyUI — self-hosted fonts, no third-party requests, and static meta and structured data so link previews and crawlers work without server rendering.',
      'Containerised the whole toolchain: a Node image for development, and a multi-stage build that compiles the bundle and serves it from nginx, so the host needs nothing installed but Docker.',
      'Automated deployment with GitHub Actions — every push to main builds and publishes, behind a concurrency gate so a queued deploy waits for the running one instead of racing it.',
      'Tuned nginx for the SPA: a history-API fallback, gzip, and immutable year-long caching on Vite’s fingerprinted assets.',
    ],
    stack: [
      'Vue 3',
      'Vite',
      'Tailwind CSS',
      'Docker',
      'Docker Compose',
      'nginx',
      'GitHub Actions',
      'CI/CD',
    ],
    // TODO: point at the repo once it is public.
    href: null,
  },
]

/*
 * Employment history, newest first — the order the list renders in, so it doubles as the
 * reverse-chronological reading a recruiter expects without any sorting at render time.
 *
 * `start`/`end` carry a machine-readable YYYY-MM alongside the display label so the template
 * can emit <time datetime>. `end: null` means the role is current and renders as "Present".
 *
 * `open` marks the entry expanded on first paint. Exactly one should carry it: a section of
 * closed bars reads as an empty page, and the most recent role is the one worth showing.
 */
const experience = [
  {
    id: 'be-healthy-group',
    company: 'Be Healthy Group',
    role: 'PHP Developer',
    context: 'Multi-vendor e-commerce, OpenCart',
    start: { datetime: '2026-03', label: 'Mar 2026' },
    end: { datetime: '2026-07', label: 'Jul 2026' },
    open: true,
    summary: [
      'Maintained a multi-vendor OpenCart platform, working across storefront, catalogue, and checkout in a large legacy codebase.',
      'Implemented per-store product restrictions, keeping pet products off the storefronts of vendors that do not sell them.',
      'Added support for multiple suppliers on a single product, and implemented shipping cost calculation.',
      'Introduced Redis caching for product data, cutting repeated database reads on catalogue pages.',
      'Built back-in-stock notifications, letting customers register interest in an unavailable product and be told when it returned.',
      'Proposed request and response hydration layers, and fixes for the N+1 query problems found across the codebase.',
    ],
    stack: ['PHP', 'OpenCart', 'MySQL', 'Redis', 'Git'],
  },
  {
    id: 'eternus',
    company: 'Eternus',
    role: 'Laravel Developer',
    context: 'CMS platforms for online casino review sites',
    start: { datetime: '2025-09', label: 'Sep 2025' },
    end: { datetime: '2026-03', label: 'Mar 2026' },
    summary: [
      'Maintained the codebase and database across seven Laravel CMS applications publishing online casino reviews — the first three months as the only developer on all seven.',
      'Built modules for managing on-page SEO across the sites, putting metadata and page structure in editors’ hands instead of requiring a developer for every change.',
      'Deployed with Laravel Forge, and provisioned VPS servers through it for the applications running on on-premise infrastructure.',
      'Implemented Figma designs as Vue.js components in TypeScript.',
      'Built a centralised admin platform with two colleagues — a Laravel API server behind a Vue.js and TypeScript frontend — so admins could manage every site from one place, and migrated two of the sites onto it.',
    ],
    stack: [
      'Laravel',
      'PHP',
      'MySQL',
      'Vue.js',
      'TypeScript',
      'REST APIs',
      'Laravel Forge',
      'VPS provisioning',
      'Docker',
      'SEO',
      'Figma',
    ],
  },
  {
    id: 'involve',
    company: 'Involve',
    role: 'PHP Developer',
    context: 'B2B lab-grown diamond & jewellery platform',
    start: { datetime: '2024-11', label: 'Nov 2024' },
    end: { datetime: '2025-09', label: 'Sep 2025' },
    summary: [
      'Built a multi-step configurator for bespoke jewellery, walking buyers through diamond specifications and then the design of the ring, bracelet, or necklace it is set into.',
      'Built the admin module behind it — reviewing and adjusting configured pieces, keeping a full history of every change, and preparing each one for the order flow.',
      'Implemented search and filtering across the platform\'s product listings.',
      'Maintained and extended the application day to day, working in a custom in-house PHP framework rather than an off-the-shelf one.',
      'Developed against Docker locally, with production on DigitalOcean and an on-premise server running as the staging environment.',
    ],
    stack: ['PHP', 'PostgreSQL', 'Vue.js', 'jQuery', 'Docker', 'DigitalOcean', 'Git', 'Figma'],
  },
  {
    id: 'papaya',
    company: 'Papaya',
    role: 'Laravel Developer',
    context: 'SaaS security & compliance platform',
    start: { datetime: '2023-02', label: 'Feb 2023' },
    end: { datetime: '2024-11', label: 'Nov 2024' },
    summary: [
      'Designed and shipped a Document Management System with document versioning and full history tracking.',
      'Built a custom questionnaire builder, letting admins create dynamic compliance assessments with custom fields, conditional logic, and response tracking.',
      'Rebuilt the authentication flow — login, registration, and password reset — in Vue.js to Figma specifications.',
      'Built and maintained features across a SaaS security and compliance platform — Laravel on the backend, Vue.js on the front.',
      'Implemented REST APIs and optimised backend queries, reducing response times across the application.',
      'Designed reusable Vue.js components and shared state management, improving UI consistency and cutting duplication.',
      'Developed in containerised Gitpod.io cloud workspaces, with the platform deployed to DigitalOcean.',
    ],
    stack: [
      'Laravel',
      'PHP',
      'Vue.js',
      'REST APIs',
      'MySQL',
      'Docker',
      'Gitpod',
      'DigitalOcean',
      'Git',
      'Figma',
    ],
  },
  {
    id: 'sample-solutions',
    company: 'Sample Solutions',
    role: 'Laravel Developer',
    context: 'CRM platform, app.sales.rocks',
    start: { datetime: '2021-11', label: 'Nov 2021' },
    end: { datetime: '2023-02', label: 'Feb 2023' },
    summary: [
      'Introduced the service-repository pattern, separating business logic from data access.',
      'Refactored legacy code behind unit and feature tests written in PHPUnit.',
      'Migrated the Vue.js frontend onto the Vuexy and BootstrapVue theme.',
      'Developed CRM features using Laravel, Vue.js, and the Serverless framework.',
      'Re-architected two separate codebases — one Laravel, one Python — into a set of Serverless microservices, with the infrastructure defined as code.',
      'Integrated the new Python services with the Vue.js frontend of app.sales.rocks.',
      'Ran the stack in Docker locally and deployed the Serverless microservices to AWS.',
    ],
    stack: [
      'Laravel',
      'Vue.js',
      'REST APIs',
      'PHPUnit',
      'MySQL',
      'Figma',
      'Python',
      'Serverless',
      'Microservices',
      'Infrastructure as Code',
      'AWS',
      'Docker',
      'Git',
    ],
  },
  {
    id: 'hitech',
    company: 'Hi Tech Corp',
    role: 'PHP Developer',
    context: 'Atlas ERP, manufacturing',
    start: { datetime: '2018-01', label: 'Jan 2018' },
    end: { datetime: '2021-11', label: 'Nov 2021' },
    summary: [
      'Built new modules for Atlas, the in-house ERP, using CodeIgniter, PHP, MySQL, and jQuery.',
      'Wrote internal APIs connecting two factory machines to the ERP.',
      'Rebuilt the existing resource-management software as a new Laravel application, Fixit.',
      'Fixed bugs and refactored modules across MySQL reports and jQuery charts.',
      'Containerised the development environment with Docker.',
      'Added Memcached on the application server, caching the expensive ERP reports and queries that dominated page load.',
    ],
    // TODO: you told me GitHub Actions but the badge here said GitLab — confirm which.
    stack: [
      'PHP',
      'CodeIgniter',
      'Laravel',
      'MySQL',
      'jQuery',
      'jQueryUI',
      'MVC',
      'Docker',
      'Memcached',
    ],
  },
]
</script>

<template>
  <section
    id="intro"
    tabindex="-1"
    aria-labelledby="intro-heading"
    class="mx-auto grid max-w-6xl gap-12 px-6 lg:min-h-[min(100svh-4rem,44rem)] lg:grid-cols-[1fr_26rem] lg:items-stretch"
  >
    <div class="max-w-xl pt-16 lg:self-center lg:pt-0">
      <h1 id="intro-heading" class="display text-4xl sm:text-5xl lg:text-6xl xl:text-7xl">
        Hi, I'm Aleksandar
      </h1>

      <div class="text-base-content/70 mt-6 space-y-5 text-base leading-relaxed sm:mt-8 sm:space-y-6 sm:text-lg">
        <p>
          A backend developer experienced in PHP and Laravel, building and maintaining
          the web applications behind ERP, CRM, and SaaS platforms.
        </p>
        <p>
          For most of that time I've also been the one containerising those applications and
          shipping them — Docker, CI/CD pipelines, and deployments to AWS, DigitalOcean, and
          on-premise servers. Infrastructure is the side of the work I'm moving into now.
        </p>
      </div>

      <p class="mt-12">
        <a
          href="#experience"
          class="link-rule focus-visible:outline-primary text-sm font-medium tracking-wide focus-visible:outline-2 focus-visible:outline-offset-4"
        >
          See where I've worked
        </a>
      </p>
    </div>

    <div class="pb-16 lg:pb-0">
      <div
        class="mx-auto aspect-[2/3] w-full max-w-80 lg:max-w-none min-[90rem]:aspect-[527/1492]"
      >
        <Portrait />
      </div>
    </div>
  </section>

  <section
    id="skills"
    tabindex="-1"
    aria-labelledby="skills-heading"
    class="border-base-content/10 border-t"
  >
    <div class="mx-auto max-w-6xl px-6 py-16 sm:py-24">
      <h2 id="skills-heading" class="display text-3xl sm:text-4xl">Skills</h2>

      <div class="mt-12 grid gap-12 sm:grid-cols-2 lg:grid-cols-3">
        <div v-for="skill in skills" :key="skill.group">
          <h3 class="text-base-content/70 text-xs font-semibold tracking-[0.15em] uppercase">
            {{ skill.group }}
          </h3>
          <ul class="mt-4 space-y-2">
            <li v-for="item in skill.items" :key="item" class="text-lg">
              {{ item }}
            </li>
          </ul>
        </div>
      </div>
    </div>
  </section>

  <section
    id="experience"
    tabindex="-1"
    aria-labelledby="experience-heading"
    class="border-base-content/10 border-t"
  >
    <div class="mx-auto max-w-6xl px-6 py-16 sm:py-24">
      <div class="flex flex-wrap items-baseline justify-between gap-x-6 gap-y-3">
        <h2 id="experience-heading" class="display text-3xl sm:text-4xl">Experience</h2>
        <a
          href="https://stage.bel4o.dev"
          target="_blank"
          rel="noopener nofollow"
          class="link-rule focus-visible:outline-primary text-sm font-medium focus-visible:outline-2 focus-visible:outline-offset-4"
        >
          My staging site
          <span class="sr-only">(opens in new tab)</span>
          <span aria-hidden="true">&nearr;</span>
        </a>
      </div>

      <ul class="divide-base-content/10 mt-12 divide-y">
        <li v-for="job in experience" :key="job.id" class="py-8 sm:py-10">
          <details class="group collapse" :open="job.open">
            <summary
              class="collapse-title focus-visible:outline-primary min-h-0 cursor-pointer list-none p-0 focus-visible:outline-2 focus-visible:outline-offset-4 [&::-webkit-details-marker]:hidden"
            >
              <div class="flex flex-col gap-1 sm:flex-row sm:items-baseline sm:justify-between sm:gap-6">
                <h3 class="display text-2xl">{{ job.company }}</h3>
                <p class="text-base-content/70 shrink-0 text-sm">
                  <time :datetime="job.start.datetime">{{ job.start.label }}</time>
                  <span aria-hidden="true"> — </span>
                  <span class="sr-only">to</span>
                  <time v-if="job.end" :datetime="job.end.datetime">{{ job.end.label }}</time>
                  <template v-else>Present</template>
                </p>
              </div>

              <div class="mt-2 flex items-center justify-between gap-4">
                <p class="text-base-content/70">
                  {{ job.role }}<span aria-hidden="true"> · </span
                  ><span class="sr-only">, </span>{{ job.context }}
                </p>
                <svg
                  class="text-base-content/70 size-5 shrink-0 group-open:rotate-180 motion-safe:transition-transform"
                  viewBox="0 0 20 20"
                  fill="none"
                  stroke="currentColor"
                  stroke-width="1.5"
                  aria-hidden="true"
                >
                  <path d="M5 7.5 10 12.5 15 7.5" stroke-linecap="round" stroke-linejoin="round" />
                </svg>
              </div>
            </summary>

            <div class="collapse-content p-0">
              <ul class="text-base-content/70 mt-5 max-w-2xl space-y-3 leading-relaxed">
                <li v-for="(point, i) in job.summary" :key="i" class="flex gap-3">
                  <span class="text-base-content/40 select-none" aria-hidden="true">—</span>
                  <span>{{ point }}</span>
                </li>
              </ul>
            </div>
          </details>

          <ul v-if="job.stack.length" class="mt-6 flex flex-wrap gap-2">
            <li v-for="tech in job.stack" :key="tech">
              <span class="badge badge-soft badge-primary badge-sm">{{ tech }}</span>
            </li>
          </ul>
        </li>
      </ul>
    </div>
  </section>

  <section
    id="projects"
    tabindex="-1"
    aria-labelledby="projects-heading"
    class="border-base-content/10 border-t"
  >
    <div class="mx-auto max-w-6xl px-6 py-16 sm:py-24">
      <h2 id="projects-heading" class="display text-3xl sm:text-4xl">Projects</h2>

      <ul class="divide-base-content/10 mt-12 divide-y">
        <li v-for="project in projects" :key="project.id" class="py-8 first:pt-0 sm:py-10">
          <div class="flex flex-col gap-1 sm:flex-row sm:items-baseline sm:justify-between sm:gap-6">
            <h3 class="display text-2xl">{{ project.name }}</h3>
            <p class="text-base-content/70 shrink-0 text-sm">{{ project.context }}</p>
          </div>

          <ul class="text-base-content/70 mt-5 max-w-2xl space-y-3 leading-relaxed">
            <li v-for="(point, i) in project.summary" :key="i" class="flex gap-3">
              <span class="text-base-content/40 select-none" aria-hidden="true">—</span>
              <span>{{ point }}</span>
            </li>
          </ul>

          <ul class="mt-6 flex flex-wrap gap-2">
            <li v-for="tech in project.stack" :key="tech">
              <span class="badge badge-outline badge-sm">{{ tech }}</span>
            </li>
          </ul>

          <p v-if="project.href" class="mt-8">
            <a
              :href="project.href"
              class="link-rule focus-visible:outline-primary text-sm font-medium focus-visible:outline-2 focus-visible:outline-offset-4"
            >
              View the source for {{ project.name }}
            </a>
          </p>
        </li>
      </ul>
    </div>
  </section>

  <section
    id="contact"
    tabindex="-1"
    aria-labelledby="contact-heading"
    class="border-base-content/10 border-t"
  >
    <div class="mx-auto max-w-6xl px-6 py-16 sm:py-24">
      <h2 id="contact-heading" class="display text-3xl sm:text-4xl">Contact</h2>
      <p class="text-base-content/70 mt-6 max-w-xl text-lg leading-relaxed">
        I'm open to backend and DevOps roles right now, permanent or part-time. If you're
        building something in PHP or Laravel, or you need someone who ships it as well as
        writes it, I'd like to hear about it.
      </p>
      <p class="mt-10">
        <a
          href="mailto:bel4ophp@gmail.com"
          class="display link-rule focus-visible:outline-primary text-2xl focus-visible:outline-2 focus-visible:outline-offset-4 sm:text-3xl"
        >
          bel4ophp@gmail.com
        </a>
      </p>

      <ul class="mt-10 flex flex-wrap gap-x-8 gap-y-3">
        <li>
          <a
            href="https://github.com/bel4onzz"
            rel="me noopener"
            target="_blank"
            class="link-rule focus-visible:outline-primary text-sm font-medium focus-visible:outline-2 focus-visible:outline-offset-4"
          >
            GitHub
            <span class="sr-only">profile, bel4onzz (opens in new tab)</span>
            <span aria-hidden="true">&nearr;</span>
          </a>
        </li>
        <li>
          <a
            href="https://github.com/bel4ophp"
            rel="me noopener"
            target="_blank"
            class="link-rule focus-visible:outline-primary text-sm font-medium focus-visible:outline-2 focus-visible:outline-offset-4"
          >
            GitHub
            <span class="sr-only">profile, bel4ophp (opens in new tab)</span>
            <span aria-hidden="true">&nearr;</span>
          </a>
        </li>
        <li>
          <a
            href="https://www.linkedin.com/in/aleksandar-vasilevski-74063697"
            rel="me noopener"
            target="_blank"
            class="link-rule focus-visible:outline-primary text-sm font-medium focus-visible:outline-2 focus-visible:outline-offset-4"
          >
            LinkedIn
            <span class="sr-only">profile, Aleksandar Vasilevski (opens in new tab)</span>
            <span aria-hidden="true">&nearr;</span>
          </a>
        </li>
      </ul>
    </div>
  </section>
</template>