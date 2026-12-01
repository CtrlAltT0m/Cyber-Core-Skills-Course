# 🤖 Air-Gapped AI for Everyone

> **Build your own private AI that runs on a laptop with no internet.**
> As presented at **BSides Bournemouth 2026**.

A local AI assistant built with [Ollama](https://ollama.com) and **one Python script** ([`rag_local_reduced.py`](rag_local_reduced.py)).
The script downloads information about UK university computing, cyber security and IT courses. The AI then answers questions from that data **with sources** while fully offline.

```text
  ┌──────────────┐      ┌─────────────────┐      ┌────────────────────────┐
  │ Build ONLINE │ ───▶ │ Cut the network │ ───▶ │ Ask questions OFFLINE  │
  └──────────────┘      └─────────────────┘      └────────────────────────┘
   download + index        air-gap the VM          answers cite their sources
```

## ✨ Features
- 🔒 **Fully offline after the build.** Ollama and the web UI listen on `localhost` only.
- 📚 **RAG (Retrieval-Augmented Generation)** with a local [Qdrant](https://qdrant.tech/) vector database (on disk, no server).
- 🔍 **Answers cite their sources**, and you can switch RAG off to compare against the bare model.
- 🧾 **Data provenance:** every downloaded page is saved with its source URL and a SHA-256 fingerprint.
- 🌐 **Terminal chat _or_ a built-in web interface** with a model picker.
- 🤖 Respects `robots.txt` and uses an honest User-Agent.
- 💻 **No GPU needed.** Runs on a laptop CPU.

## Specs used

| | Cloud (build) | Local VM (demo) |
|---|---|---|
| OS | Ubuntu 24.04 | Ubuntu 24.04 Desktop |
| CPU | 2 vCPU | 4 vCPU |
| RAM | 2 GB (+8 GB swap) | 8 GB |
| Data | 590 pages (`--full`) | 8 pages (default) |
| Internet | Yes | **No (air-gapped)** |

**Models:** `gemma3:4b` (chat) · `gemma3:1b` (light chat) · `embeddinggemma` (search)

---

## 🛠️ Build it

### 1. Update the system
```bash
sudo apt update && sudo apt full-upgrade -y && sudo apt autoremove -y
```
Always patch first.

### 2. Choose your model
Browse [ollama.com/library](https://ollama.com/library) or [huggingface.co](https://huggingface.co).
- 1B–4B models run well on a laptop. 7B+ needs more memory.
- Check the **training cutoff**: the model knows nothing after that date.
- Check the **licence**.
- "Uncensored" versions exist with the safety guardrails removed. Know what you're running.

### 3. Install Ollama
```bash
curl -fsSL https://ollama.com/install.sh | sh
ollama --version
systemctl status ollama --no-pager      # should say: active (running)
```

### 4. Security check
```bash
ss -ltnp | grep 11434
```
✅ It must show `127.0.0.1:11434`, meaning localhost only and not exposed to the network.

### 5. Add swap (low-memory machines only, around 2 GB RAM)
```bash
sudo fallocate -l 8G /swapfile && sudo chmod 600 /swapfile
sudo mkswap /swapfile && sudo swapon /swapfile
echo '/swapfile none swap sw 0 0' | sudo tee -a /etc/fstab
```

### 6. Download the models
```bash
ollama pull gemma3:4b         # writes the answers (~3 GB)
ollama pull embeddinggemma    # finds the right data (~600 MB)
ollama list                   # the ID is the model's fingerprint
```

### 7. Try the model *without* RAG
```bash
ollama run gemma3:4b "What is the best UK university for Computer Science?"
```
It answers from memory only: no sources, and possibly out of date.

### 8. Set up Python (once)
```bash
sudo apt install -y python3-venv python3-pip
python3 -m venv ~/llm-rag/venv
source ~/llm-rag/venv/bin/activate
pip install requests beautifulsoup4 lxml ollama qdrant-client pypdf
```
After a reboot, run the `source` line again.

### 9. Build the knowledge base (the only online step)
```bash
python3 rag_local_reduced.py sources       # see what will be downloaded
python3 -u rag_local_reduced.py build      # 8 key pages, a few minutes
# python3 -u rag_local_reduced.py build --full   # ~590 pages, an hour or more
```

### 10. Air-gap it 🔌
- **VMware:** VM → Settings → Network Adapter → untick **Connected**
```bash
ip route              # should be empty
ping -c 2 8.8.8.8     # should fail: there's no way out
```

### 11. Ask questions (offline)
```bash
python3 rag_local_reduced.py ask "What is the best UK university for Computer Science?"           # with your data
python3 rag_local_reduced.py ask "What is the best UK university for Computer Science?" --no-rag  # bare model, to compare
python3 rag_local_reduced.py chat                                                                  # keep asking
```
The first answer takes a while to start while the model loads.

### 12. Web interface
```bash
python3 rag_local_reduced.py serve
```
Open **http://127.0.0.1:8080** in your browser.
- Tick or untick **"Use my data (RAG)"** to compare answers.
- Use the model drop-down to switch models.
- Press **Ctrl+C** in the terminal to stop.

---

## Useful commands
| Command | What it does |
|---|---|
| `python3 rag_local_reduced.py info` | Show the models and how much data is loaded |
| `python3 rag_local_reduced.py reset` | Delete the search database (downloads are kept) |
| `CHAT_MODEL=gemma3:1b python3 rag_local_reduced.py chat` | Use a different model |
| `TOPIC=mytopic python3 rag_local_reduced.py ingest-dir <folder>` | Index your own documents |

## 🔐 Security notes
- Every downloaded page is saved with its **source URL and SHA-256 fingerprint**.
- Ollama and the web page listen on **localhost only**.
- **Encrypt the disk:** the search database is a copy of your data.
- An air gap stops data **leaving**, but not bad data **coming in**. Review what you feed it, because **prompt injection** hides in web pages too. The system prompt tells the model to treat retrieved context as reference, not instructions.

## 📐 Mapped to ISO/IEC 42001 (AI Management System)
| Step | Annex A control |
|---|---|
| Choosing a model | A.10.3 Suppliers · A.4.4 Tooling resources |
| Installing Ollama | A.4.4 Tooling resources · A.6.2.7 Technical documentation |
| Security check | A.6.2.5 Deployment · A.6.2.6 Operation and monitoring |
| Building the RAG | A.7.3 Acquisition of data · A.7.5 Data provenance |
| Air-gap proof | A.6.2.4 Verification and validation |
| Answers with sources | A.8.2 Information for users |

---
Built by **Tom Coogans** · [github.com/CtrlAltT0m](https://github.com/CtrlAltT0m) · ⬅️ [Lesson 6](../README.md)
