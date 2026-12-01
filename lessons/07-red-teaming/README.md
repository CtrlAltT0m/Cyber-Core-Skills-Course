# Lesson 7 – Red Teaming: You built it, you HACK it! 📕

> You've built networks, servers and Linux boxes in the earlier lessons. Now attack them, to understand how to defend them.

> ⚖️ **Legal:** only test systems you own or have **written permission** to test. In the UK, unauthorised access is an offence under the **Computer Misuse Act 1990**.

📺 **Videos:**
- [Prepping your Kali VM with PimpMyKali](https://youtu.be/AnjHZ8mYCdI)
- [Tools: nmap basics](https://youtu.be/zPm2l6k-wSQ)
- [Tools: nmap advanced, hiding your scan](https://youtu.be/JSRRPifqj14)
- [Hack The Box: "Blue" walkthrough](https://youtu.be/ofc4Muwinwk)
- 🔜 Lockheed Martin Cyber Kill Chain

## Practice platforms
| Platform | Why |
|---|---|
| [TryHackMe](https://tryhackme.com/) | Guided, beginner-friendly learning paths |
| [Hack The Box](https://www.hackthebox.com/) | Realistic machines, Pro Labs, HTB Academy |
| [VulnHub](https://www.vulnhub.com/) | Download vulnerable VMs for your own offline lab |
| [Immersive Labs](https://www.immersivelabs.com/) | Enterprise labs (often free via employers) |
| [PortSwigger Web Security Academy](https://portswigger.net/web-security) | The best free web hacking training |

## nmap cheat sheet
```bash
nmap -sn 192.168.1.0/24                 # host discovery (ping sweep)
nmap -sV -sC <IP>                       # service versions + default scripts
sudo nmap -T4 -A -p- <IP>               # all 65,535 ports, OS + versions + scripts (noisy!)
sudo nmap -sS -T2 -f <IP>               # SYN scan, slower timing, fragmented packets (stealthier)
sudo nmap -sU --top-ports 50 <IP>       # top 50 UDP ports
nmap -oA scan_results <IP>              # save output in all formats
```

## Frameworks
- **MITRE ATT&CK:** https://attack.mitre.org/ (the attacker playbook: tactics, techniques and procedures)
- **Lockheed Martin Cyber Kill Chain:** https://www.lockheedmartin.com/en-us/capabilities/cyber/cyber-kill-chain.html
  Recon → Weaponise → Deliver → Exploit → Install → Command & Control → Actions on Objectives

## Certification path
eJPT → **PNPT** → **OSCP** → CRTO / OSEP

---
⬅️ [Back to course home](../../README.md)
