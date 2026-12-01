# 🛰️ Defence News RAG Assistant

> A local AI analyst that reads open-source defence and geopolitics news (NATO, UK MOD, US DoD, think tanks), indexes it, and answers questions with sources. It runs entirely on your own machine with Ollama.

[`rag_defence_news.py`](rag_defence_news.py) is the "big sibling" of the [Air-Gapped AI](../air-gapped-ai/) build. It uses news **RSS feeds and web pages**, a **Qdrant server** and several answer modes.

## Features
- 📰 Ingests RSS feeds **and** HTML pages, cleans them and chunks them with overlap
- 🏷️ Auto-tags each source by topic (NATO, UK MOD, nuclear policy, Middle East…)
- 🔁 De-duplicates content with SHA-256 hashes
- 🧠 Four answer modes: `normal`, `risk` (risk assessment), `verdict` (bottom line), `brief` (short intel-style summary)
- 🗂️ Manage your own source list: `seed`, `add`, `list`
- 💬 Interactive menu, or one-shot `ask`

## Setup
```bash
# 1. Ollama + models
curl -fsSL https://ollama.com/install.sh | sh
ollama pull llama3
ollama pull embeddinggemma

# 2. Qdrant vector database (Docker), bound to localhost only
docker run -d --name qdrant -p 127.0.0.1:6333:6333 -v ~/llm-rag/qdrant:/qdrant/storage qdrant/qdrant

# 3. Python environment
python3 -m venv ~/llm-rag/venv && source ~/llm-rag/venv/bin/activate
pip install requests beautifulsoup4 lxml feedparser ollama qdrant-client
```

## Usage
```bash
python3 rag_defence_news.py seed                         # write the default source list to ~/llm-rag/sources.txt
python3 rag_defence_news.py add https://example.com/rss  # add your own source
python3 rag_defence_news.py list                         # show sources
python3 rag_defence_news.py ingest                       # download, chunk, embed and store
python3 rag_defence_news.py ask "What are NATO's current priorities?" --mode brief
python3 rag_defence_news.py menu                         # interactive menu
```

> ⚠️ The answers are only as good as the sources. Treat the output as a research aid, not intelligence. Always check the cited articles.

---
Built by **Tom Coogans** · ⬅️ [Lesson 6](../README.md)
