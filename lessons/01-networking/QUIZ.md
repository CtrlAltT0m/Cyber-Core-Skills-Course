# 🧠 Lesson 1 Quiz – Networking

Answer each question, then click to reveal. Aim for **8/10** before moving on.

**1. At which OSI layer does a switch make forwarding decisions, and using what address?**
<details><summary>Answer</summary>Layer 2 (Data Link), using <b>MAC addresses</b>. A router works at Layer 3 using IP addresses.</details>

**2. How many usable host addresses are in a /26 subnet?**
<details><summary>Answer</summary><b>62</b>. A /26 leaves 6 host bits, so 2⁶ = 64 addresses, minus the network and broadcast addresses.</details>

**3. What is the wildcard mask for 255.255.255.0, as used in OSPF and ACLs?**
<details><summary>Answer</summary><b>0.0.0.255</b>: subtract each octet from 255.</details>

**4. Why should VTY lines use `transport input ssh` and never Telnet?**
<details><summary>Answer</summary>Telnet sends everything, <b>including passwords</b>, in clear text. SSH encrypts the session.</details>

**5. Which has the lower (more trusted) Administrative Distance: OSPF or a static route?**
<details><summary>Answer</summary>A <b>static route (AD 1)</b>. OSPF is 110, EIGRP 90, RIP 120.</details>

**6. In HSRP, VRRP and GLBP, does the higher or lower priority win?**
<details><summary>Answer</summary><b>Higher</b> priority wins (default 100). Of the three, only GLBP load-balances by default.</details>

**7. Where should you place an extended ACL, and why?**
<details><summary>Answer</summary><b>Close to the source</b>, so unwanted traffic is dropped before it crosses the network. Standard ACLs (source-only) go close to the destination.</details>

**8. What does `switchport port-security mac-address sticky` do?**
<details><summary>Answer</summary>It <b>learns</b> the MAC addresses currently connected and saves them to the running config, so only those devices are allowed on the port.</details>

**9. What attack do BPDU Guard and PortFast together help protect against?**
<details><summary>Answer</summary>A rogue switch sending <b>BPDUs to take over Spanning Tree</b> (becoming root bridge). BPDU Guard shuts the access port down if a BPDU arrives.</details>

**10. NAT overload is configured but inside hosts still can't reach the internet. What's commonly missing?**
<details><summary>Answer</summary>A <b>default route</b> (<code>ip route 0.0.0.0 0.0.0.0 &lt;exit-interface&gt;</code>), or the <code>ip nat inside</code> / <code>ip nat outside</code> interface commands.</details>

---
⬅️ [Lesson 1 notes](README.md) · [Course home](../../README.md)
