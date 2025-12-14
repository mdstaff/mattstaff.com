# mattstaff.com

Personal website, blog, and consulting services - Built with Astro, deployed on Cloudflare Pages.

## Structure
- `apps/landing` - Main landing page (www.mattstaff.com)
- `apps/blog` - Technical blog (blog.mattstaff.com)  
- `apps/consulting` - Consulting services (hire.mattstaff.com)
- `packages/ui` - Shared design system

## Development
```bash
# Using just (primary)
just dev-blog
just build-all

# Using pnpm (fallback)
pnpm dev:blog
pnpm build:all
```

## Tech Stack
- **Framework:** Astro
- **Monorepo:** pnpm workspaces
- **Command Runner:** just
- **Hosting:** Cloudflare Pages
- **Node:** 22.17.1, pnpm 9.15.0

Run `just --list` to see all available commands.
