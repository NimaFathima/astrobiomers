# AstroBiomers frontend

React + TypeScript + Vite + Tailwind CSS + shadcn/ui. Built by Sakhil N Maju for the AstroBiomers team project; see the root README for the whole system.

```bash
cp .env.example .env     # set VITE_API_URL (default http://localhost:8000/api)
npm ci
npm run dev              # development server
npm run build            # production build (output in dist/)
```

Pages: Home, Features, Knowledge Graph, AI Assistant, Research, Trends, About, Contact.

Optional environment flags: `VITE_MOCK_KG=1` and `VITE_TRENDS_MOCK=1` make the Knowledge Graph and Trends pages use built-in sample data instead of the backend.

Accessibility pieces live in `src/hooks/useTextToSpeech.ts`, `src/hooks/useKeyboardShortcuts.ts`, `src/components/LiveRegion.tsx`, `src/components/AudioChart.tsx` and `src/utils/sonification.ts`.
