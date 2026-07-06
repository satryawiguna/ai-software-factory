# Frontend Technology Stack Recommendations

---

## Stack Options

### Stack A: Next.js + React + TypeScript (Recommended for most web apps)

| Category         | Choice                                      | Rationale                                                    |
| ---------------- | ------------------------------------------- | ------------------------------------------------------------ |
| Framework        | Next.js 14+                                 | SSR, file-based routing, App Router, React Server Components |
| Language         | TypeScript                                  | Type safety, better DX, fewer runtime errors                 |
| Styling          | Tailwind CSS                                | Utility-first, fast development, small bundle                |
| State Management | Zustand (global) + React Query (server)     | Simple global state, powerful server state                   |
| Form Handling    | React Hook Form + Zod                       | Performant forms + schema validation                         |
| Testing          | Vitest + React Testing Library + Playwright | Fast unit tests, component tests, reliable E2E               |
| Linting          | ESLint + Prettier + Biome                   | Consistent code style                                        |

**Best for**: SaaS web apps, marketing sites, e-commerce, dashboards.

### Stack B: Remix + React + TypeScript

| Category     | Choice                                 |
| ------------ | -------------------------------------- |
| Framework    | Remix                                  |
| Language     | TypeScript                             |
| Styling      | Tailwind CSS                           |
| Data Loading | Remix loaders/actions (server-centric) |
| Forms        | Remix Form + Zod                       |
| Testing      | Vitest + Playwright                    |

**Best for**: Content-heavy sites, form-intensive apps, progressive enhancement.

### Stack C: Vite + React + TypeScript (SPA)

| Category  | Choice                |
| --------- | --------------------- |
| Framework | Vite + React          |
| Language  | TypeScript            |
| Routing   | React Router v6       |
| Styling   | Tailwind CSS          |
| State     | Zustand + React Query |
| Testing   | Vitest + Playwright   |

**Best for**: SPAs with a separate backend, admin panels, internal tools.

---

## Decision Matrix

| Need                                   | Choose                                    |
| -------------------------------------- | ----------------------------------------- |
| SEO-critical, SSR required             | Next.js or Remix                          |
| Full-stack with API routes             | Next.js                                   |
| Content-heavy, progressive enhancement | Remix                                     |
| Admin panel / internal tool            | Vite SPA                                  |
| Mobile-first PWA                       | Next.js + service worker                  |
| Large team, long-lived project         | Next.js + TypeScript + full testing stack |

---

## Bundler / Build Tools

| Tool               | When to Use                               |
| ------------------ | ----------------------------------------- |
| Next.js (built-in) | Default for Next.js projects              |
| Vite               | SPAs, libraries, non-Next.js projects     |
| Turbopack          | Next.js development (faster than webpack) |
| tsup / esbuild     | Library development                       |

---

## Component Libraries

| Library           | When to Use                                 |
| ----------------- | ------------------------------------------- |
| shadcn/ui         | Modern, customizable, copy-paste components |
| Radix UI          | Headless, accessible primitives             |
| MUI (Material UI) | Enterprise, comprehensive design system     |
| Ant Design        | Enterprise, especially for dashboards       |
| Chakra UI         | Simple, accessible, good DX                 |

**Recommendation**: shadcn/ui for most projects. MUI for enterprise design systems.

---

## Related Knowledge

- `knowledge/implementation/testing-strategies.md`
- `standards/models/products/aes-ui.md` — AES-UI spec
