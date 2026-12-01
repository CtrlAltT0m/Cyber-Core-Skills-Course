# Lesson 2 – Virtualisation 🌐

> Build your own home lab: a hypervisor, some ISOs, and you're ready for every other lesson in this course.

📺 **Videos:** [Theory & vSphere walkthrough](https://youtu.be/at7nPdJ9HIk) · [Let's get practical: ESXi & vSphere](https://youtu.be/Gjt-PDhIkog)

## Hypervisors

| Hypervisor | Type | Cost | Best for |
|---|---|---|---|
| [VirtualBox](https://www.virtualbox.org/wiki/Downloads) | Type 2 (runs on your OS) | Free | First lab on a laptop |
| [VMware Workstation Pro](https://www.vmware.com/products/desktop-hypervisor/workstation-and-fusion) | Type 2 | Free for personal use | Snapshots, lab networks |
| [Proxmox VE](https://www.proxmox.com/en/downloads) | Type 1 (bare metal) | Free / open source | A dedicated home-lab server |
| VMware ESXi / vSphere | Type 1 | Licensed (Broadcom) | Enterprise skills, VCP |

> 💡 **Type 1** runs directly on the hardware. **Type 2** runs as an app on Windows, macOS or Linux.
> On a budget? An old PC with 16 GB+ RAM running Proxmox makes a great home lab.

## ISOs

| OS | Link | Notes |
|---|---|---|
| Ubuntu | https://ubuntu.com/download | Desktop and Server editions |
| Rocky Linux | https://rockylinux.org/download | RHEL-compatible (replaces CentOS, which is end-of-life) |
| Kali Linux | https://www.kali.org/get-kali/ | Prebuilt VMware/VirtualBox images available |
| Windows Server / Windows 11 | https://www.microsoft.com/en-gb/evalcenter | Free evaluation (sign-up, 90–180 days) |

## Lab tips
- 🧠 **Snapshots** are your undo button. Take one before every big change.
- 🌐 Use **NAT** or **host-only** networks to keep vulnerable lab VMs off your home network.
- 💾 Thin-provision disks to save space.
- 🔒 Never expose lab VMs (especially deliberately vulnerable ones) to the internet.

---
⬅️ [Back to course home](../../README.md)
