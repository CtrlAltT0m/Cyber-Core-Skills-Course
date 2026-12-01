# Lesson 6 – Scripting & AI (Python and Bash) 🐍

> Automate the boring stuff, build your own tools, then build your own private AI.

## Projects in this lesson

| Project | What you'll build | Level |
|---|---|---|
| [🔌 Port scanner](port_scanner.py) | A TCP port scanner in about 60 lines of Python, using only the standard library | Beginner |
| [🤖 Air-Gapped AI for Everyone](air-gapped-ai/) | A private, offline AI assistant with RAG, sources and a web UI. **BSides Bournemouth 2026 talk** | Intermediate |
| [🛰️ Defence News RAG](defence-news-rag/) | A local AI analyst over open-source defence news feeds, with risk / verdict / brief modes | Intermediate |

## 🔌 Port scanner
```bash
python3 port_scanner.py scanme.nmap.org 20 100
```
```text
--------------------------------------------------
Scanning target: 45.33.32.156 (ports 20-100)
--------------------------------------------------
[+] Port 22 is open
[+] Port 80 is open
--------------------------------------------------
Done. 2 open port(s): [22, 80]
```
**What it teaches:** sockets, `connect_ex`, timeouts, command-line arguments and error handling.

> ⚖️ Only scan systems you own or have written permission to test. [scanme.nmap.org](http://scanme.nmap.org) is provided by the Nmap project for exactly this.

**Stretch goals:** add threading for speed, banner grabbing, UDP scanning, or CSV output.

## Learning resources
| Type | Resource |
|---|---|
| Course | [Automate the Boring Stuff with Python](https://automatetheboringstuff.com/) (free online) |
| Course | [Complete Python Bootcamp (Udemy)](https://www.udemy.com/course/complete-python-bootcamp/) |
| Bash | [Bash Beginners Guide](https://tldp.org/LDP/Bash-Beginners-Guide/html/) · [DevHints cheat sheet](https://devhints.io/bash) |
| IDE | [VS Code](https://code.visualstudio.com/) · [Jupyter](https://jupyter.org/) |
| Community | [Python Discord](https://discord.com/invite/python) |

---
⬅️ [Back to course home](../../README.md)
