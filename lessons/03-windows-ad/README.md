# Lesson 3 – Windows Server & Active Directory 🖥️

> Build a complete Windows domain: Domain Controller, File Server, IIS Web Server, Exchange and domain-joined clients.

📺 **Videos:**
- [Part 1: Building a host DC and file server](https://youtu.be/obURjd9nPo8)
- [Part 2a: Domain Controller (AD, GPO, users, groups, joining a client)](https://youtu.be/VldZS0CKY7k)
- [Part 2b: File Server](https://youtu.be/HyFWSXwtDWE)
- [Part 2c: IIS Web Server](https://youtu.be/XxbrDUC_0ts)
- [Part 2d: Exchange Server](https://youtu.be/rGhSQiYuh8A)
- [Top Up: Planning a Windows domain](https://youtu.be/lflE6aATAWw)
- [Top Up: Windows 11 VM with TPM / Secure Boot bypass](https://youtu.be/cLS3TVrqXfk)

## Links
- Windows Server evaluation: https://www.microsoft.com/en-gb/evalcenter
- Windows 11 ISO: https://www.microsoft.com/software-download/windows11
- Design your domain: https://online.visual-paradigm.com/

## Build checklists

### 🏛️ Domain Controller
1. Build the server
2. Set the hostname
3. Set a **static** IP address (point DNS at itself)
4. Install **Active Directory Domain Services** and promote to a DC
5. Check DNS is working (`nslookup <domain>`)
6. Create OUs, users and groups (**AGDLP**: Accounts → Global groups → Domain Local groups → Permissions)
7. Apply Group Policy (security baseline, software deployment)

### 📁 File Server
1. Build the server, set hostname and static IP
2. Join it to the domain
3. Create the folder structure
4. Share the folders
5. Assign NTFS and share permissions to **Domain Local** groups

### 📧 Exchange Server
1. Build the server, set hostname and static IP
2. Join it to the domain
3. Install the prerequisites
4. Install Exchange Server 2019 (or Exchange Server SE)
5. Create mailboxes
6. Send a test email between users

### 🌐 Web Server (IIS)
1. Build the server, set hostname and static IP
2. Join it to the domain
3. Install the **Web Server (IIS)** role
4. Set permissions
5. Publish the website

### 💻 Windows 10/11 client
1. Build the client, set hostname and IP (DNS = your DC)
2. Join it to the domain
3. Log on as a test domain user

### PowerShell quick wins
```powershell
Rename-Computer -NewName "DC01" -Restart
New-NetIPAddress -InterfaceAlias "Ethernet" -IPAddress 10.0.0.10 -PrefixLength 24 -DefaultGateway 10.0.0.1
Set-DnsClientServerAddress -InterfaceAlias "Ethernet" -ServerAddresses 127.0.0.1
Install-WindowsFeature AD-Domain-Services -IncludeManagementTools
Install-ADDSForest -DomainName "lab.local"
Add-Computer -DomainName "lab.local" -Restart        # on member servers and clients
```

---

## Top Up: Windows 11 install on unsupported (lab) hardware

> ⚠️ **Lab use only.** Bypassing TPM and Secure Boot removes protections Windows 11 relies on. Most hypervisors (VMware, Hyper-V, Proxmox) can add a **virtual TPM** instead, which is the better fix.

At the **Install now** screen:
1. Press **Shift + F10** to open a command prompt, then run `regedit`.
2. Go to `HKEY_LOCAL_MACHINE\SYSTEM\Setup`.
3. Create a new key called **`LabConfig`**.
4. Inside it, create these **DWORD (32-bit)** values and set each to **`1`**:
   - `BypassTPMCheck`
   - `BypassSecureBootCheck`
   - `BypassRAMCheck` *(optional; not advised, since Windows 11 really needs 4 GB+)*
5. Close Regedit and the command prompt, then continue the install.

**Remove the "System requirements not met" desktop watermark:**
`HKEY_CURRENT_USER\Control Panel\UnsupportedHardwareNotificationCache` → DWORD **`SV2`** = **`0`**

---
⬅️ [Back to course home](../../README.md)
