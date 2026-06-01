# صوت الميدان (Sawt Al-Midan)

منصة إخبارية مجتمعية مخصصة للتقارير المستقلة، الأخبار العاجلة، والصحافة الاستقصائية.

## Tech Stack

- **Next.js 15** (App Router) — SSR/SEO
- **Tailwind CSS v4** — editorial styling
- **Lucide React** — icons
- **RTL Arabic** — Amiri (headings) + Cairo (body)

## Getting Started

```bash
npm install
npm run dev
```

Open [http://localhost:3100](http://localhost:3100).

## Project Structure

```
src/
├── app/
│   ├── globals.css      # RTL theme, typography, utilities
│   ├── layout.tsx       # Root layout (ar, dir=rtl, fonts)
│   └── page.tsx
├── components/
│   └── layout/
│       ├── BreakingNewsTicker.tsx
│       ├── Footer.tsx
│       ├── Header.tsx
│       ├── SiteShell.tsx
│       └── ThemeProvider.tsx
└── lib/
    └── constants.ts     # Nav, footer, breaking news data
```

## Implementation Phases

1. ✅ **Phase 1:** Setup, RTL layout, Header, Footer, Breaking ticker
2. ⏳ **Phase 2:** ArticleCard, CategorySection, SectionTitle, MediaWidget
3. ⏳ **Phase 3:** Homepage media grid with mock Arabic data
4. ⏳ **Phase 4:** Article page, tip submission form
