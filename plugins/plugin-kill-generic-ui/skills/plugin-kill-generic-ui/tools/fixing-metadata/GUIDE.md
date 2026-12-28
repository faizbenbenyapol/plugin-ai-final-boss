---
name: fixing-metadata
description: >
  Audit and fix HTML metadata including page titles, meta descriptions, canonical URLs, Open Graph
  tags, Twitter cards, favicons, JSON-LD structured data, and robots directives. Use when adding
  SEO metadata, fixing social share previews, reviewing Open Graph tags, setting up canonical URLs,
  or shipping new pages that need correct meta tags.
version: 1.0.1
license: MIT
---

# fixing-metadata

Standard tags are assumed known. This file sets order, limits and the spots that slip most.

**Order:** duplicates and correctness → title and description → canonical and indexing → social cards → icons → structured data → locale.

**Slips most often:**
- two systems emitting the same tag; keep metadata in one place per page, following the project's existing pattern (Next.js metadata API, react-helmet, manual head)
- title, description, canonical and `og:url` that disagree
- relative URLs in `og:image` or `twitter:image`; they must be absolute
- staging or preview pages left indexable; `noindex` left on public pages
- localized or paginated pages whose canonical points to the wrong page; `hreflang` to pages that don't exist
- dynamic strings not escaped

**Limits:**
- JSON-LD only for content actually rendered. Never invent ratings, reviews, prices or organization details.
- Diff scoped to metadata. Don't migrate frameworks or SEO libraries unless asked.

Verify social cards on a real URL, not localhost; if you can't, say so.
