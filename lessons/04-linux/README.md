# Lesson 4 – Linux 🐧

> Linux runs the internet, the cloud and most security tooling. Get comfortable on the command line and everything else gets easier.

📺 **Videos:** [Linux OS introduction](https://youtu.be/Jjm0FtaIpSU) · [Build a VM (Ubuntu & Kali)](https://youtu.be/Y3zSuk-AtFg) · [Basic commands](https://youtu.be/S1HZFnFl3lc) · [Update & upgrade (short)](https://youtube.com/shorts/mhRmZdi-Gtk) · [Text editors: vi / Vim / nano / gedit](https://youtu.be/d-Cr0jJinS0)

## Distributions

| Category | Distro | Link |
|---|---|---|
| General / server | Ubuntu | https://ubuntu.com/download |
| | Debian | https://www.debian.org/distrib/ |
| | Linux Mint | https://linuxmint.com/ |
| Enterprise (RHEL family) | Red Hat Enterprise Linux | https://www.redhat.com/en/technologies/linux-platforms/enterprise-linux |
| | Rocky Linux | https://rockylinux.org/ |
| | CentOS Stream | https://www.centos.org/download/ (CentOS Linux 7/8 is end-of-life) |
| Security / pentesting | Kali Linux | https://www.kali.org/ |
| | Parrot OS | https://www.parrotsec.org/ |
| | SANS Slingshot | https://www.sans.org/tools/slingshot/ |
| Privacy | Tails | https://tails.net/ |
| Single-board | Raspberry Pi OS | https://www.raspberrypi.com/software/ |
| Just for fun 😄 | Hannah Montana Linux | https://hannahmontana.sourceforge.net/ |

More: [popular Linux distributions compared](https://www.stackscale.com/blog/popular-linux-distributions/)

---

## The basics

### Reading the prompt
| Symbol | Meaning |
|---|---|
| `~` | Your home folder |
| `$` | Logged in as a normal user |
| `#` | Logged in as **root** (be careful!) |

- Files starting with a dot (`.bashrc`) are **hidden**.
- **Ctrl + C** stops the running command. **↑** recalls previous commands. **Tab** auto-completes.

### Getting help
```bash
man <command>          # full manual
<command> --help       # quick help
whatis <command>       # one-line description
tldr <command>         # practical examples (install: sudo apt install tldr)
```
Wildcards: `*` = any characters, `?` = exactly one character.

### Moving around
```bash
pwd                    # where am I?
cd /home/user/Desktop  # absolute path
cd ..                  # up one level (relative path)
cd ~                   # home folder
ls -la                 # long list including hidden files (alias: ll)
```

### Reading files
```bash
cat file.txt           # print the whole file
less file.txt          # scroll through (q to quit)
head -n 20 file.txt    # first 20 lines
tail -f /var/log/syslog   # follow a log live
strings binary.bin     # readable text inside a binary file
```

### Working with files
```bash
touch notes.txt                  # create an empty file
echo "hello" > notes.txt         # overwrite
echo "world" >> notes.txt        # append
cp source.txt backup.txt         # copy
mv old.txt new.txt               # rename
mv file.txt ~/Downloads/         # move
mkdir -p lab/scans               # create folders
rm file.txt                      # delete (no recycle bin!)
rm -r folder/                    # delete a folder
```

### Installing software (Debian / Ubuntu / Kali)
```bash
sudo apt update                  # refresh the package list
sudo apt upgrade -y              # install updates
sudo apt install vim -y          # install a package
wget <url>                       # download a file
```
> `sudo` runs one command as root, provided you're in the **sudo** (Debian) or **wheel** (RHEL) group.

---

## vi / Vim survival guide
```text
vim notes.txt     open (or create) a file
i                 insert mode (start typing)
Esc               back to command mode
:w                save
:wq               save and quit
:q!               quit without saving
dd                delete the current line
/word             search
```
More: https://vim.rtorr.com/

---

## Top Linux commands

| Command | What it does |
|---|---|
| `ls`, `pwd`, `cd` | List, show current folder, change folder |
| `mkdir`, `cp`, `mv`, `rm`, `touch` | Create, copy, move/rename, delete, create empty file |
| `ln -s` | Create a symbolic link (shortcut) |
| `cat`, `less`, `head`, `tail` | Read files |
| `echo`, `clear`, `history` | Print text, clear screen, show past commands |
| `grep` | Search for text (`grep -ri "password" /etc`) |
| `find` | Find files (`find / -name "*.conf" 2>/dev/null`) |
| `sort`, `uniq`, `wc`, `cut` | Process text output |
| `diff`, `cmp`, `comm` | Compare files |
| `tar -cvf` / `tar -xvf` | Create / extract an archive |
| `zip`, `unzip` | Zip files |
| `chmod`, `chown` | Change permissions / ownership |
| `useradd`, `usermod`, `passwd` | Manage users |
| `whoami`, `id`, `uname -a` | Who am I, my groups, OS info |
| `ps aux`, `top`, `htop` | Running processes |
| `kill`, `pkill`, `killall` | Stop processes |
| `systemctl status/start/stop/enable` | Manage services |
| `journalctl -u <service>` | Read a service's logs |
| `df -h`, `du -sh`, `mount`, `lsblk` | Disks and storage |
| `ip a`, `ss -tulpn`, `ping`, `traceroute` | Networking |
| `ssh`, `scp` | Remote login and file copy |
| `wget`, `curl` | Download / talk to web services |
| `ufw`, `iptables`, `nft` | Firewalls |
| `apt`, `dnf`, `pacman` | Package managers (by distro) |
| `export`, `alias` | Environment variables, command shortcuts |
| `dd` | Raw disk copy (bootable USBs). **Double-check the target!** |
| `whereis`, `which` | Locate a program |
| `cal` | Calendar |
| `reboot`, `shutdown -h now` | Restart / power off |

---
⬅️ [Back to course home](../../README.md) · 🧠 [Take the quiz](QUIZ.md)
