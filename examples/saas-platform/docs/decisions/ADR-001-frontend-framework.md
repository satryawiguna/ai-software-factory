# ADR-001: Frontend Framework Selection

## Status

Accepted

## Context

TaskFlow requires a modern frontend framework that supports server-side rendering for SEO, has a strong ecosystem, and enables rapid development. The team has React experience.

## Decision

We will use Next.js 14 with the App Router and React Server Components.

## Alternatives Considered

| Alternative | Reason Not Chosen                             |
| ----------- | --------------------------------------------- |
| Remix       | Smaller ecosystem, less community adoption    |
| Vue/Nuxt    | Team lacks Vue experience — learning curve    |
| Vite SPA    | No built-in SSR — would need additional setup |

## Consequences

**Positive**:

- SSR out of the box for SEO-critical pages
- React Server Components reduce client-side JS bundle
- File-based routing simplifies navigation structure
- Vercel deployment option for early stages

**Negative**:

- Heavier than a simple SPA for non-SEO pages (admin dashboard)
- Server Components require mental model shift from traditional React

**Neutral**:

- Team needs minimal training (React experience transfers)
