# Lesson 5 – Blue Teaming & SIEM Building 📘

> You've built the network (Lesson 1), the servers (Lessons 2–4) and you'll attack them (Lesson 7). This lesson is about **seeing** those attacks: collect the logs, detect the bad stuff, respond.

📺 **Videos:** 🔜 Coming soon. The notes and lab below are ready now.

## Contents
- [The SOC in one picture](#the-soc-in-one-picture)
- [🧪 Lab: build a free SIEM with Wazuh](#-lab-build-a-free-siem-with-wazuh)
- [Windows logging that matters](#windows-logging-that-matters)
- [Linux logging that matters](#linux-logging-that-matters)
- [Detect your own Lesson 7 attacks](#detect-your-own-lesson-7-attacks)
- [Incident response (NIST SP 800-61)](#incident-response-nist-sp-800-61)
- [Tools and certifications](#tools-and-certifications)

---

## The SOC in one picture
```mermaid
flowchart LR
    A[Endpoints<br/>Windows / Linux] -->|agents| S[(SIEM<br/>Wazuh / Splunk / Elastic)]
    N[Network<br/>firewall, IDS, DNS] -->|syslog| S
    C[Cloud<br/>CloudTrail, Entra ID] -->|API| S
    S -->|rules + correlation| AL[Alerts]
    AL --> T{Analyst triage}
    T -->|false positive| TU[Tune the rule]
    T -->|true positive| IR[Incident response]
```

| Term | Meaning |
|---|---|
| **SIEM** | Security Information and Event Management: collects, stores, searches and correlates logs |
| **EDR** | Endpoint Detection and Response: deep visibility and response on each host |
| **SOAR** | Security Orchestration, Automation and Response: automates the playbooks |
| **IOC** | Indicator of Compromise: a hash, IP, domain or file that shows bad activity |
| **TTP** | Tactics, Techniques and Procedures: *how* the attacker behaves (see [MITRE ATT&CK](https://attack.mitre.org/)) |
| **True / false positive** | A real threat that alerted / an alert that wasn't a real threat |

---

## 🧪 Lab: build a free SIEM with Wazuh
[Wazuh](https://wazuh.com/) is a free, open-source SIEM + XDR. It's a great first SIEM because it comes with ready-made rules, MITRE ATT&CK mapping and a dashboard.

**You need:** an Ubuntu 22.04/24.04 VM with **4 vCPU, 8 GB RAM, 50 GB disk**, plus the Windows and Linux VMs from earlier lessons.

### 1. Install the all-in-one server
```bash
curl -sO https://packages.wazuh.com/4.x/wazuh-install.sh
sudo bash ./wazuh-install.sh -a
```
At the end it prints the **admin password**. Save it in your password manager.
Browse to `https://<wazuh-server-ip>` (accept the self-signed certificate in your lab).

> 📌 Check the [Wazuh quickstart](https://documentation.wazuh.com/current/quickstart.html) for the current version and requirements before you install.

### 2. Add agents
In the dashboard: **Agents → Deploy new agent**, choose the OS, and copy the generated command onto each VM:
- **Windows** (your Lesson 3 Domain Controller and client): run the PowerShell command as Administrator, then `NET START WazuhSvc`
- **Linux** (your Lesson 4 VM): run the `apt`/`rpm` command, then `sudo systemctl enable --now wazuh-agent`

### 3. Prove it works
| Do this on a monitored host | You should see |
|---|---|
| Fail to log in 5 times | Brute-force / authentication failure alerts |
| `sudo useradd hacker` (Linux) or `net user hacker P@ss1 /add` (Windows) | New user created alert |
| Create a file in `/etc` or `C:\Windows\System32` | File Integrity Monitoring alert |
| Run an `nmap` scan from Kali at a host | Port scan / network alerts (if a network IDS is feeding in) |

### 4. Go further
- Install **[Sysmon](https://learn.microsoft.com/en-us/sysinternals/downloads/sysmon)** on Windows with a community config (e.g. [SwiftOnSecurity](https://github.com/SwiftOnSecurity/sysmon-config) or [olafhartong/sysmon-modular](https://github.com/olafhartong/sysmon-modular)) and forward its logs to Wazuh.
- Add **Suricata** as a network IDS on a SPAN port (see the [Lesson 1 SPAN config](../01-networking/README.md#span-port-mirroring-for-an-ids-or-wireshark)).
- Write your first custom rule.

---

## Windows logging that matters

| Event ID | What it means | Why you care |
|---|---|---|
| **4624** | Successful logon | Who logged in, where from, and how (logon type 2 = local, 3 = network, 10 = RDP) |
| **4625** | Failed logon | Brute force and password spraying |
| **4720** | User account created | Attacker persistence |
| **4728 / 4732 / 4756** | User added to a security group | Privilege escalation (e.g. added to Domain Admins) |
| **4688** | New process created | What ran (enable command-line logging!) |
| **4698** | Scheduled task created | Persistence |
| **7045** | New service installed | Persistence / lateral movement (PsExec) |
| **1102** | Security log cleared | 🚩 Someone is covering their tracks |
| **4104** | PowerShell script block logged | Malicious PowerShell (enable via GPO) |
| **Sysmon 1 / 3 / 11** | Process create / network connection / file create | Detailed endpoint telemetry |

```powershell
# Last 20 failed logons
Get-WinEvent -FilterHashtable @{LogName='Security'; Id=4625} -MaxEvents 20 |
  Select-Object TimeCreated, @{n='User';e={$_.Properties[5].Value}}, @{n='Source';e={$_.Properties[19].Value}}
```

## Linux logging that matters
```bash
sudo journalctl -u ssh --since "1 hour ago"          # SSH activity
sudo grep "Failed password" /var/log/auth.log | tail  # failed SSH logins (Debian/Ubuntu)
sudo lastb | head                                     # failed logins
last -a | head                                        # successful logins
sudo ausearch -m USER_LOGIN --start today             # auditd login events (if installed)
```

---

## Detect your own Lesson 7 attacks
Purple teaming: run the attack, then find it.

| Attack (Lesson 7) | MITRE ATT&CK | Where it shows up |
|---|---|---|
| `nmap -A -p-` scan | T1046 Network Service Discovery | Firewall/IDS logs, lots of connections from one IP |
| SSH / RDP password guessing | T1110 Brute Force | Linux `auth.log`, Windows 4625 |
| New local admin | T1136 Create Account | Windows 4720 + 4732 |
| Scheduled task persistence | T1053 Scheduled Task/Job | Windows 4698, Sysmon 1 |
| Clearing logs | T1070 Indicator Removal | Windows 1102 |
| EternalBlue (HTB "Blue") | T1210 Exploitation of Remote Services | IDS signatures, SMB anomalies, Sysmon process trees |

---

## Incident response (NIST SP 800-61)
1. **Preparation:** logging on, playbooks written, contacts known, backups tested
2. **Detection & Analysis:** triage the alert, scope it (which hosts, which users, since when?)
3. **Containment:** isolate the host, disable the account, block the IOC
4. **Eradication:** remove the malware or persistence and patch the hole
5. **Recovery:** restore from known-good, monitor closely
6. **Post-incident:** lessons learned, tune detections, update the playbook

> 💡 **Golden rule:** write down *everything* with timestamps as you go. Your notes become the incident report.

---

## Tools and certifications
| Type | Options |
|---|---|
| SIEM | [Wazuh](https://wazuh.com/) (free) · [Splunk](https://www.splunk.com/) (free tier up to 500 MB/day) · [Elastic Security](https://www.elastic.co/security) · [Security Onion](https://securityonionsolutions.com/) · Microsoft Sentinel |
| Endpoint | [Sysmon](https://learn.microsoft.com/en-us/sysinternals/downloads/sysmon) · [Velociraptor](https://docs.velociraptor.app/) (DFIR) |
| Network | [Wireshark](https://www.wireshark.org/) · [Suricata](https://suricata.io/) · [Zeek](https://zeek.org/) |
| Practice | [TryHackMe SOC Level 1](https://tryhackme.com/path/outline/soclevel1) · [Blue Team Labs Online](https://blueteamlabs.online/) · [LetsDefend](https://letsdefend.io/) · [CyberDefenders](https://cyberdefenders.org/) |
| Certs | CompTIA **CySA+** · Security Blue Team **BTL1** · Splunk Core Certified User · GIAC **GCIH** |

---
⬅️ [Back to course home](../../README.md) · ➡️ [Lesson 6: Scripting & AI](../06-scripting/README.md)
