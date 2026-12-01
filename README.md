<div align="center">

<img src="assets/welcome.gif" alt="Welcome to the Cyber Core Skills Course" width="100%">

# 🛡️ Cyber Core Skills Course

**A free, hands-on course that takes you from zero to building, automating and hacking your own lab.**
Networking · Virtualisation · Windows AD · Linux · Scripting · AI · Red Teaming · Cloud · Automation · GRC

[![YouTube](https://img.shields.io/badge/Watch%20on-YouTube-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/playlist?list=PL8Gn6RI0ZV6WLJvhoeGGNGSVf-7ConER_)
[![Subscribe](https://img.shields.io/badge/Subscribe-@CtrlAltT0m-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/@CtrlAltT0m?sub_confirmation=1)
[![Free](https://img.shields.io/badge/Price-FREE-2EA44F?style=for-the-badge)](#-course-contents)
[![Links](https://img.shields.io/badge/All%20links-Linktree-43E55E?style=for-the-badge&logo=linktree&logoColor=white)](https://linktr.ee/ctrlaltt0m)

[![CI](https://github.com/CtrlAltT0m/Cyber-Core-Skills-Course/actions/workflows/ci.yml/badge.svg)](https://github.com/CtrlAltT0m/Cyber-Core-Skills-Course/actions/workflows/ci.yml)

</div>

---

## 👋 About this course
Every lesson pairs a **YouTube video** with **notes, cheat sheets and working code** in this repo. You build a real lab as you go: routers and switches, a Windows domain, Linux servers, a private AI, and cloud infrastructure built entirely as code. Then you attack it.

**Who it's for:** career changers, students, IT staff moving into security, and anyone preparing for CCNA, Security+, AWS, PNPT or OSCP.

**What you need:** a laptop with 16 GB RAM (8 GB will do for most lessons), a free hypervisor, and curiosity.

### How to use it
1. ⭐ **Star** this repo so you can find it again (and it helps others find it)
2. 📺 Watch the lesson video
3. 📂 Open the lesson folder and follow along with the notes
4. 🧪 Do the lab, break it, fix it
5. 🔁 Move on to the next lesson

---

## 🗺️ Learning roadmap
```mermaid
flowchart LR
    L0([0 · Start here]) --> L1[1 · Networking]
    L1 --> L2[2 · Virtualisation<br/>build your lab]
    L2 --> L3[3 · Windows AD]
    L2 --> L4[4 · Linux]
    L3 --> L5[5 · Blue Team<br/>& SIEM]
    L4 --> L5
    L4 --> L6[6 · Python, Bash<br/>& offline AI]
    L5 <-->|purple team| L7[7 · Red Team]
    L6 --> L8[8 · Cloud & IaC]
    L8 --> L9[9 · Automation]
    L9 --> L10[10 · GRC]
    L10 --> L11([11 · Soft skills<br/>& career])
```
**Build it → Break it → Detect it → Automate it → Govern it.** Each lesson reuses the lab from the one before.

---

## 🚀 Featured builds

| | Build | Lesson |
|---|---|---|
| 🤖 | **[Air-Gapped AI for Everyone](lessons/06-scripting/air-gapped-ai/)**: a private, offline AI assistant with RAG, cited sources and a web UI (BSides Bournemouth 2026). Also a [standalone repo](https://github.com/CtrlAltT0m/air-gapped-ai). | 6 |
| ☁️ | **[Windows domain in AWS with Terraform + Ansible](lessons/08-cloud/#-lab-windows-domain-in-aws-with-terraform--ansible)**: one `apply`, one playbook, a working AD lab | 8 |
| 🛰️ | **[Defence News RAG](lessons/06-scripting/defence-news-rag/)**: a local AI analyst over open-source news feeds | 6 |
| 🔌 | **[Python port scanner](lessons/06-scripting/port_scanner.py)**: your first security tool | 6 |
| 📘 | **[Build a free SIEM with Wazuh](lessons/05-blue-team/#-lab-build-a-free-siem-with-wazuh)**, then detect your own Lesson 7 attacks (purple teaming) | 5 |
| 🔀 | **[Cisco + VyOS cheat sheet](lessons/01-networking/)**: switching, routing, FHRP, NAT, ACLs and hardening | 1 |

---

## 📚 Course contents

| # | Lesson | Videos | Notes & code | Status |
|---|---|---|---|---|
| 0 | ✨ Introduction | [Course intro](https://youtu.be/m7YyZsV1-FY) · [Meet the trainer](https://youtu.be/vApoZVUKIjc) | n/a | ✅ |
| 1 | 🔀 Networking | [Playlist](https://www.youtube.com/playlist?list=PL8Gn6RI0ZV6XhCHF9dJyn-fYsumbUeu6h) | [lessons/01-networking](lessons/01-networking/) · [🧠 Quiz](lessons/01-networking/QUIZ.md) | ✅ |
| 2 | 🌐 Virtualisation | [Playlist](https://www.youtube.com/playlist?list=PL8Gn6RI0ZV6WFIoLyBu_opczoOMa_aS38) | [lessons/02-virtualisation](lessons/02-virtualisation/) | ✅ |
| 3 | 🖥️ Windows Server & Active Directory | [Playlist](https://www.youtube.com/playlist?list=PL8Gn6RI0ZV6UGwpQMSt_xxlpz2hI8drwS) | [lessons/03-windows-ad](lessons/03-windows-ad/) | ✅ |
| 4 | 🐧 Linux | [Playlist](https://www.youtube.com/playlist?list=PL8Gn6RI0ZV6UCbWvkdB-0rpD2iu9XqLfG) | [lessons/04-linux](lessons/04-linux/) · [🧠 Quiz](lessons/04-linux/QUIZ.md) | 🟡 Part 3 coming |
| 5 | 📘 Blue Teaming & SIEM | n/a | [lessons/05-blue-team](lessons/05-blue-team/) | 🟡 Notes and Wazuh lab live, videos coming |
| 6 | 🐍 Scripting & AI (Python / Bash) | n/a | [lessons/06-scripting](lessons/06-scripting/) | 🟡 Code live, videos coming |
| 7 | 📕 Red Teaming: you built it, you HACK it! | [Playlist](https://www.youtube.com/playlist?list=PL8Gn6RI0ZV6UKmCOD1ZnBBT59kndm6WZs) | [lessons/07-red-teaming](lessons/07-red-teaming/) | ✅ |
| 8 | ☁️ Cloud | n/a | [lessons/08-cloud](lessons/08-cloud/) | 🟡 Notes and lab live, videos coming |
| 9 | 🧱 Building with Automation | [Intro](https://youtu.be/hThx_L_pLFc) · [GitHub](https://youtu.be/PxEYfB6bgQo) | See the [Lesson 8 IaC lab](lessons/08-cloud/) | 🟡 |
| 10 | 📚 Governance, Risk & Compliance | n/a | [lessons/10-grc](lessons/10-grc/) | 🟡 Notes live |
| 11 | 🛗 Soft Skills in Cyber | [Playlist](https://www.youtube.com/playlist?list=PL8Gn6RI0ZV6XCGh9ztaPC71P7oaL4vQcu) | [lessons/11-soft-skills](lessons/11-soft-skills/) | ✅ |

<details>
<summary><b>📺 Every video, lesson by lesson (click to expand)</b></summary>

### Lesson 0: Introduction ✨
- [Course introduction (updated)](https://youtu.be/m7YyZsV1-FY) · [original](https://youtu.be/gRNQ7VI57fg)
- [Trainer introduction](https://youtu.be/vApoZVUKIjc)

### Lesson 1: Networking 🔀
- [Part 1: Networking theory](https://youtu.be/os892fRhDsU)
- [Part 2: Layer 2 switching](https://youtu.be/EjVO5kkBKJk)
- [Part 3: Layer 3 routing](https://youtu.be/_f18YJp_WAI)
- [Top Up: Subnetting](https://youtu.be/-1IRVt5mke0)
- [Top Up: VyOS router config](https://youtu.be/JJzr4sNyo7E)

### Lesson 2: Virtualisation 🌐
- [Part 1: Virtualisation theory and vSphere walkthrough](https://youtu.be/at7nPdJ9HIk)
- [Part 2: Let's get practical (ESXi and vSphere)](https://youtu.be/Gjt-PDhIkog)

### Lesson 3: Windows, Domains and Active Directory 🖥️
- [Part 1: Building a host DC and file server](https://youtu.be/obURjd9nPo8)
- [Part 2a: Domain Controller, AD, GPO, users, groups, joining a Win10 client](https://youtu.be/VldZS0CKY7k)
- [Part 2b: File server](https://youtu.be/HyFWSXwtDWE)
- [Part 2c: IIS web server](https://youtu.be/XxbrDUC_0ts)
- [Part 2d: Exchange server](https://youtu.be/rGhSQiYuh8A)
- [Top Up: Planning a Windows domain](https://youtu.be/lflE6aATAWw)
- [Top Up: Windows 11 VM with TPM and Secure Boot bypass](https://youtu.be/cLS3TVrqXfk)

### Lesson 4: Linux 🐧
- [Part 1: Linux OS introduction](https://youtu.be/Jjm0FtaIpSU)
- [Top Up: Build a Linux VM (Ubuntu and Kali)](https://youtu.be/Y3zSuk-AtFg)
- [Part 2: Basic Linux commands](https://youtu.be/S1HZFnFl3lc)
- [Short: Update and upgrade Linux](https://youtube.com/shorts/mhRmZdi-Gtk)
- [Top Up: Text editors (vi / Vim / nano / gedit)](https://youtu.be/d-Cr0jJinS0)
- 🔜 Part 3

### Lesson 5: Blue Teaming & SIEM Building 📘
- 🔜 Videos coming soon. The [notes and Wazuh SIEM lab are already here](lessons/05-blue-team/).

### Lesson 6: Scripting & AI 🐍
- 🔜 Videos coming soon. The [code is already here](lessons/06-scripting/).

### Lesson 7: Red Teaming 📕
- [Prepping your Kali VM with PimpMyKali](https://youtu.be/AnjHZ8mYCdI)
- [Tools: nmap basics](https://youtu.be/zPm2l6k-wSQ)
- [Tools: nmap advanced, hiding your scan](https://youtu.be/JSRRPifqj14)
- [Top Up: Hack The Box "Blue" walkthrough](https://youtu.be/ofc4Muwinwk)
- 🔜 Top Up: Lockheed Martin Cyber Kill Chain

### Lesson 8: Cloud ☁️
- 🔜 Videos coming soon. The [notes and IaC lab are already here](lessons/08-cloud/).

### Lesson 9: Building with Automation 🧱
- [Lesson intro](https://youtu.be/hThx_L_pLFc)
- [Tool: GitHub](https://youtu.be/PxEYfB6bgQo)

### Lesson 10: Governance, Risk and Compliance 📚
- 🔜 Part 1 and MITRE ATT&CK top-up coming soon

### Lesson 11: Soft Skills in Cyber 🛗
- [Many certificates equal one certificate!](https://youtu.be/PijiRMz4JbU)
- [Steps to cyber certification and qualification success](https://youtu.be/c1UtNSauo6c)
- [Building a personal brand (basics)](https://youtu.be/g_sbXnU-6x4)
- [Top UK cyber qualifications and certifications (2022)](https://youtu.be/HNs2afu4mdY)
- [Tools to enable and support learning](https://youtu.be/3y7pPldPQQE)

</details>

---

## 🗂️ Repo structure
```text
lessons/
├── 01-networking/        Cisco IOS, Linux/Windows networking, VyOS (+ quiz)
├── 02-virtualisation/    Hypervisors, ISOs, lab tips
├── 03-windows-ad/        DC, file, web and Exchange build checklists
├── 04-linux/             Distros, commands, Vim (+ quiz)
├── 05-blue-team/         SOC basics, Wazuh SIEM lab, Windows event IDs, IR
├── 06-scripting/         Port scanner, Air-Gapped AI, Defence News RAG
├── 07-red-teaming/       Platforms, nmap, frameworks
├── 08-cloud/             AWS notes + Terraform/Ansible AD lab
├── 10-grc/               Frameworks, risk, certifications
└── 11-soft-skills/       Cert roadmaps, personal branding
assets/                   Images and banners
```

## 🎤 More from the trainer
- **[BSIDES25](https://github.com/CtrlAltT0m/BSIDES25):** a free, curated resource map for every cyber pathway (BSides Basingstoke 2025)
- **[YouTube @CtrlAltT0m](https://www.youtube.com/@CtrlAltT0m)** · **[LinkedIn](https://www.linkedin.com/in/tomcyber/)** · **[All links](https://linktr.ee/ctrlaltt0m)**

## 🤝 Contributing
Spotted a typo, a dead link or a better command? [Open an issue](https://github.com/CtrlAltT0m/Cyber-Core-Skills-Course/issues) or send a pull request. All help is welcome.

## ⚖️ Disclaimer
This content is for **education only**. Only test systems you own or have explicit written permission to test.

<div align="center">

**If this course helped you, give it a ⭐ and share it with someone starting out.**

`Learn → Build → Teach`

</div>
