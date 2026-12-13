# AstroBiomers — Space Biology Knowledge Engine

A web app for exploring space-biology research as a **knowledge graph**: papers and the biological stressors / phenotypes they mention are stored in Neo4j, served by a FastAPI backend, and explored through a React interface with a question-answering assistant and accessibility features (read-aloud, keyboard control, sound-based chart reading).

Built by our team for the **NASA Space Apps Challenge 2025** (space-biology knowledge challenge) and submitted there. I have no placement or result to report.

## Team and roles

| Who | Worked on |
|---|---|
| **Nima Fathima** | Backend and database: FastAPI services, the knowledge-graph pipeline, Neo4j loading and querying |
| **Sakhil N Maju** | Frontend: the React interface |
| Other team members | Contributed to the project (not listed here yet) |

Work was shared across laptops and accounts, so **git commit authorship in the original team repository does not reflect who did what**. This repository was re-created from that repository's final files with a fresh history, so there is no commit log to read roles from.

## What is in the box

```
backend/
  main.py                 FastAPI app (the entry point): knowledge-graph, trends and chat routes
  api/                    routes + services (Neo4j access, RAG question answering, evidence, trends)
  knowledge_graph/        pipeline: data acquisition -> preprocessing -> entity/relation extraction
                          -> resolution/ontology alignment -> Neo4j loader
  data/raw/curated_papers.json     607 curated paper records (input)
  data/pipeline_output/            output of one saved pipeline run (see "Honest status")
frontend/                 React + TypeScript + Vite + Tailwind + shadcn/ui
data/neo4j_export.cypher  the graph as Cypher statements, so it can be loaded without re-running the pipeline
docs/                     original design documents (see note below)
render.yaml, backend/Dockerfile   deployment config used for Render
```

`backend/api/main.py` is an older, alternative app (papers / entities / search routes). The app that is actually run is `backend/main.py`.

## Features

- **Knowledge-graph explorer**: search an entity and see connected papers and stressors/phenotypes as a graph.
- **Research assistant** (`/api/chat/ask`): extracts entities from the question, retrieves a subgraph and evidence snippets from Neo4j, and answers with an LLM if an `OPENAI_API_KEY` or `ANTHROPIC_API_KEY` is configured. Without a key it returns a plain template answer built from the retrieved papers.
- **Trends**: publication and topic statistics endpoints.
- **Accessibility**: text-to-speech, keyboard shortcuts, screen-reader live regions, a guided tour, and "audio chart" sonification of data.

## Honest status

- **The graph is small.** `data/neo4j_export.cypher` holds **148 Paper nodes, 6 Stressor nodes, 2 Phenotype nodes and 60 `MENTIONS` relationships**. It is a demonstration graph, not a full space-biology knowledge base.
- **The saved pipeline run** in `backend/data/pipeline_output/` processed 100 papers and extracted 49 entities and 9 relationships; topic modelling and entity resolution produced 0 results in that run, and it loaded 98 papers, 6 stressors, 2 phenotypes and 42 relationships. A different, earlier run (50 papers) failed with a JSON-serialisation error and is not included. The pipeline code has not been re-run for this repository.
- **No accuracy numbers.** The original module README listed NER F1 scores and coverage percentages. They were never measured, so they were removed.
- **Frontend mock modes.** The Knowledge Graph and Trends pages can use built-in sample data (`VITE_MOCK_KG`, `VITE_TRENDS_MOCK`), and the Trends page can fall back to generated data. If the backend is unreachable the interface may therefore show sample data, not real results.
- **Not verified for this repository:** the backend was only compiled (syntax-checked), not run against a live Neo4j; there is no automated test suite; the live deployment is not maintained.
- `docs/` contains the original design documents. They describe a larger planned system (PostgreSQL, Redis, Elasticsearch, vector DB, community features) than what was built. Treat them as design intent.
- No authentication on the API.

## Run it locally

You need Python 3.11+, Node 20+ and a Neo4j database (Neo4j Desktop or a free Aura instance).

```bash
# 1. Backend
cd backend
cp .env.example .env            # then set NEO4J_URI, NEO4J_USER, NEO4J_PASSWORD, NEO4J_DATABASE
python -m venv .venv && source .venv/bin/activate      # Windows: .venv\Scripts\activate
pip install -r requirements.txt
uvicorn main:app --reload --port 8000                  # API docs at http://localhost:8000/docs

# 2. Load the graph (once), e.g. in the Neo4j Browser or with cypher-shell:
#    run the statements in data/neo4j_export.cypher
#    NOTE: the file begins with MATCH (n) DETACH DELETE n; it wipes the target database first.

# 3. Frontend
cd ../frontend
cp .env.example .env            # VITE_API_URL=http://localhost:8000/api
npm ci
npm run dev
```

`requirements.txt` is heavy (PyTorch, transformers, spaCy) because it covers the NLP pipeline. The pipeline is optional if you only load the exported graph.

Set `NEO4J_DATABASE` to the database you loaded into (the code defaults to `astrobiomers`; the example file uses `neo4j`, the default on Aura).

## Security note

Never commit a real `.env`. Only `.env.example` files with placeholders are in this repository, and `.env` is git-ignored.

## License

MIT, see `LICENSE`.
