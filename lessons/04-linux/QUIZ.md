# 🧠 Lesson 4 Quiz – Linux

Answer each question, then click to reveal. Aim for **8/10** before moving on.

**1. Your prompt ends in `#` instead of `$`. What does that tell you?**
<details><summary>Answer</summary>You're logged in as <b>root</b>. Be careful, because nothing will stop you breaking the system.</details>

**2. What's the difference between `>` and `>>`?**
<details><summary>Answer</summary><code>&gt;</code> <b>overwrites</b> the file. <code>&gt;&gt;</code> <b>appends</b> to the end of it.</details>

**3. How do you list *all* files, including hidden ones, with permissions and owners?**
<details><summary>Answer</summary><code>ls -la</code></details>

**4. What does `chmod 640 report.txt` set?**
<details><summary>Answer</summary>Owner <b>read/write</b> (6), group <b>read</b> (4), others <b>nothing</b> (0).</details>

**5. You're in Vim and want to quit without saving. What do you type?**
<details><summary>Answer</summary><code>Esc</code> then <code>:q!</code></details>

**6. Which command shows which ports are listening and which process owns them?**
<details><summary>Answer</summary><code>sudo ss -tulpn</code> (the older equivalent is <code>netstat -tulpn</code>)</details>

**7. How do you search every file under `/etc` for the word "password", ignoring case?**
<details><summary>Answer</summary><code>grep -ri "password" /etc</code></details>

**8. What's the difference between `apt update` and `apt upgrade`?**
<details><summary>Answer</summary><code>update</code> <b>refreshes the list</b> of available packages. <code>upgrade</code> actually <b>installs</b> the newer versions.</details>

**9. A service won't start. Which two commands show you its status and its logs?**
<details><summary>Answer</summary><code>systemctl status &lt;service&gt;</code> and <code>journalctl -u &lt;service&gt;</code></details>

**10. Why is `dd` nicknamed "disk destroyer"?**
<details><summary>Answer</summary>It writes raw data to whatever device you give it in <code>of=</code>. Pick the wrong disk and you <b>overwrite it with no undo</b>. Always check with <code>lsblk</code> first.</details>

---
⬅️ [Lesson 4 notes](README.md) · [Course home](../../README.md)
