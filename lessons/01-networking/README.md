# Lesson 1 – Networking 🔀

> Cisco IOS, Linux and Windows networking commands, plus a VyOS router build, all used in the lesson videos.
> Practise everything here in **Cisco Packet Tracer**, **EVE-NG** or **GNS3** before touching real kit.

📺 **Videos:** [Theory](https://youtu.be/os892fRhDsU) · [Layer 2 Switching](https://youtu.be/EjVO5kkBKJk) · [Layer 3 Routing](https://youtu.be/_f18YJp_WAI) · [Subnetting](https://youtu.be/-1IRVt5mke0) · [VyOS Router](https://youtu.be/JJzr4sNyo7E)

## Contents
- [Useful links](#useful-links)
- [Host commands (Linux and Windows)](#host-commands)
- [Cisco IOS basics](#cisco-ios-basics)
- [Switch configuration](#switch-configuration)
- [Switch security](#switch-security)
- [Router configuration](#router-configuration)
- [Routing](#routing)
- [First Hop Redundancy (HSRP, VRRP, GLBP)](#first-hop-redundancy-protocols-fhrp)
- [NAT / PAT](#nat--pat-overload)
- [ACLs](#access-control-lists-acls)
- [IPv6](#ipv6)
- [Device hardening checklist](#device-hardening-checklist)
- [Cisco ASA](#cisco-asa--ssh-access)
- [VyOS router](#vyos-router)

---

## Useful links
| Resource | Link |
|---|---|
| Cisco cheat sheets | https://packetlife.net/library/cheat-sheets/ |
| Network diagram tool | https://online.visual-paradigm.com/ |
| Packet Tracer | https://www.netacad.com/cisco-packet-tracer |

---

## Host commands

### Linux
```bash
ip a                                            # show interfaces and IP addresses
ip route                                        # show the routing table

sudo ip addr add 192.168.1.1/24 dev ens33       # add an IP address (lost on reboot)
sudo ip route add default via 192.168.1.254 dev ens33   # add a default gateway
sudo ip link set dev ens33 up                   # bring an interface up
sudo ip link set dev ens33 down                 # take an interface down

ss -tulpn                                       # listening ports and the process behind them
w                                               # who is logged in
ps aux                                          # running processes
df -h                                           # disk usage
```
> 💡 For a permanent IP on Ubuntu, use **Netplan** (`/etc/netplan/*.yaml`) then `sudo netplan apply`.

### Windows
```powershell
ipconfig /all          # full adapter details (IP, DNS, MAC, DHCP)
route print            # routing table
arp -a                 # ARP cache (IP to MAC)
netstat -noab          # connections with owning process (run as admin)
Get-NetIPConfiguration # PowerShell equivalent of ipconfig
```

---

## Cisco IOS basics

| Mode | Command | Prompt | Used for |
|---|---|---|---|
| User EXEC | (login) | `Sw1>` | Basic show commands |
| Privileged EXEC | `enable` | `Sw1#` | All show / debug / copy commands |
| Global config | `configure terminal` | `Sw1(config)#` | Settings for the whole device |
| Interface config | `interface fa0/1` | `Sw1(config-if)#` | Settings for one port |

```cisco
exit                          ! go back one mode
end                           ! jump straight back to privileged EXEC
Ctrl+C / Ctrl+Shift+6         ! break out of a command or a stuck lookup
copy running-config startup-config   ! SAVE YOUR WORK (short: copy run start / wr)
?                             ! context help
Tab                           ! auto-complete
do show ip interface brief    ! run a show command from any config mode
```

---

## Switch configuration

### Base config
```cisco
enable
configure terminal
 hostname Sw1
 no ip domain-lookup
 service password-encryption
 enable secret <STRONG-PASSWORD>
 username admin secret <STRONG-PASSWORD>
 ip default-gateway 192.168.1.254
!
line console 0
 login local
 exec-timeout 4 0
 logging synchronous
!
line vty 0 15
 transport input ssh
 login local
 exec-timeout 4 0
 logging synchronous
!
interface vlan 1
 ip address 192.168.1.100 255.255.255.0
 no shutdown
end
show running-config
show ip interface brief
```
> ⚠️ Never allow Telnet in production: it sends passwords in clear text. Use `transport input ssh`.

### VLANs
```cisco
vlan 10
 name LAN
vlan 20
 name OTHERLAN
!
interface fa0/1
 switchport mode access
 switchport access vlan 10
interface fa0/2
 switchport mode access
 switchport access vlan 20
!
show vlan brief
```

### Trunk ports
```cisco
interface range fa0/24, gi0/1 - 2
 switchport mode trunk
!
show interfaces trunk
```

### SSH
```cisco
ip domain-name lan.local
username admin secret <STRONG-PASSWORD>
crypto key generate rsa modulus 2048
ip ssh version 2
line vty 0 15
 transport input ssh
 login local
```

### Banner
```cisco
banner motd $ Authorised access only. All activity is monitored. $
```

### Spanning Tree
```cisco
spanning-tree mode rapid-pvst
spanning-tree vlan 10 priority 4096      ! lower priority = more likely to be root bridge
show spanning-tree
```

### PortFast and BPDU Guard (access ports only)
```cisco
interface fa0/1
 switchport mode access
 spanning-tree portfast
 spanning-tree bpduguard enable
```

### EtherChannel
```cisco
interface range fa0/1 - 4
 switchport mode trunk
 channel-group 1 mode active        ! LACP (IEEE 802.3ad, open standard)
!channel-group 1 mode desirable     ! PAgP (Cisco proprietary)
!
show etherchannel summary
```

---

## Switch security

### Port security
```cisco
interface range fa0/1 - 20
 switchport mode access
 switchport port-security
 switchport port-security maximum 2
 switchport port-security mac-address sticky
 switchport port-security violation shutdown
!
show port-security
clear port-security all
```

### Template: open (in-use) port
```cisco
interface fa0/10
 switchport mode access
 switchport access vlan 10
 switchport port-security
 switchport port-security maximum 2
 switchport port-security mac-address sticky
 spanning-tree portfast
 spanning-tree bpduguard enable
```

### Template: closed (unused) port
```cisco
interface fa0/16
 switchport mode access
 switchport access vlan 666        ! unused "black hole" VLAN
 shutdown
```

### SPAN (port mirroring, for an IDS or Wireshark)
```cisco
monitor session 1 source vlan 1
monitor session 1 destination interface fa0/19
show monitor
```

### DHCP snooping
```cisco
ip dhcp snooping
ip dhcp snooping vlan 10
interface fa0/1                    ! uplink towards the real DHCP server
 ip dhcp snooping trust
 ip dhcp snooping limit rate 100
!
show ip dhcp snooping
```

### CDP / LLDP
```cisco
show cdp neighbors detail     ! great for troubleshooting, but it leaks info to attackers
no cdp run                    ! disable globally
interface fa0/1
 no cdp enable                ! disable on one port
lldp run                      ! vendor-neutral alternative
no lldp run
```

### Other Layer 2 protections to research
- **Root Guard, BPDU Guard, Loop Guard** (STP protection)
- **Private VLANs (PVLAN)**
- **IP Source Guard**
- **Dynamic ARP Inspection (DAI)**
- **Control Plane Policing (CoPP)** (protects the device CPU from DoS)
- **VTP:** set `vtp mode transparent` or `off`. A rogue switch can wipe your VLANs.

---

## Router configuration

### Base config
```cisco
enable
configure terminal
 hostname RTR1
 no ip domain-lookup
 service password-encryption
 enable secret <STRONG-PASSWORD>
 username admin secret <STRONG-PASSWORD>
!                                   ! routers do NOT use ip default-gateway
line console 0
 login local
 exec-timeout 4 0
 logging synchronous
line vty 0 4
 transport input ssh
 transport output none
 login local
 exec-timeout 4 0
line aux 0
 no exec
!
interface gi0/0
 ip address 192.168.1.254 255.255.255.0
 no shutdown
end
show ip interface brief
```

### Serial links with PPP and CHAP
```cisco
username RTR2 password <SHARED-SECRET>   ! the OTHER router's hostname
interface se0/0/0
 ip address 22.22.22.1 255.255.255.252
 clock rate 128000                      ! DCE end only
 encapsulation ppp
 ppp authentication chap
 no shutdown
!
debug ppp authentication                ! then shut / no shut to watch it
show controllers se0/0/0                ! shows which end is DCE
```

### Inter-VLAN routing: Router on a Stick (ROAS)
```cisco
interface gi0/1
 no shutdown
interface gi0/1.10
 encapsulation dot1Q 10
 ip address 192.168.10.254 255.255.255.0
interface gi0/1.50
 encapsulation dot1Q 50
 ip address 192.168.50.254 255.255.255.0
```

---

## Routing

### Static routes (Administrative Distance 1)
```cisco
ip route 192.168.20.0 255.255.255.0 se0/0/0        ! via exit interface
ip route 192.168.20.0 255.255.255.0 22.22.22.2     ! via next-hop IP
ip route 192.168.20.0 255.255.255.0 22.22.22.6 5   ! floating static (backup, AD 5)
ip route 0.0.0.0 0.0.0.0 se0/0/0                   ! default route
show ip route
```

### RIPv2
```cisco
router rip
 version 2
 no auto-summary
 network 192.168.1.0
show ip protocols
```

### OSPFv2
```cisco
router ospf 1
 network 192.168.1.0 0.0.0.255 area 0    ! wildcard mask, area 0 = backbone
 passive-interface gi0/0                 ! no OSPF hellos towards end users
show ip ospf neighbor
```

### EIGRP
```cisco
router eigrp 1
 network 192.168.1.0 0.0.0.255
 no auto-summary
show ip eigrp neighbors
show ip eigrp topology
```

| Protocol | AD | Type | Notes |
|---|---|---|---|
| Connected | 0 | n/a | |
| Static | 1 | n/a | |
| EIGRP | 90 | Advanced distance vector | Cisco (now open RFC 7868) |
| OSPF | 110 | Link state | Open standard |
| RIP | 120 | Distance vector | Max 15 hops |

---

## First Hop Redundancy Protocols (FHRP)

| Protocol | Vendor | Load balancing | Higher priority wins? |
|---|---|---|---|
| HSRP | Cisco | No (active/standby) | ✅ Yes (default 100) |
| VRRP | Open standard | No (master/backup) | ✅ Yes (default 100) |
| GLBP | Cisco | ✅ Yes (built in) | ✅ Yes (default 100) |

```cisco
! HSRP
interface gi0/1
 ip address 192.168.1.253 255.255.255.0
 standby 1 ip 192.168.1.254        ! virtual gateway IP
 standby 1 priority 110
 standby 1 preempt
show standby brief

! VRRP
interface gi0/1
 vrrp 1 ip 192.168.1.254
show vrrp brief

! GLBP
interface gi0/1
 glbp 1 ip 192.168.1.254
 glbp 1 priority 120               ! highest becomes the Active Virtual Gateway
show glbp brief
```
> 💡 FHRPs also work on ROAS sub-interfaces. Set different priorities per VLAN to share the load.

---

## NAT / PAT (overload)
```cisco
interface gi0/1
 ip nat inside
interface se0/0/0
 ip nat outside
!
access-list 100 permit ip 192.168.1.0 0.0.0.255 any
ip nat inside source list 100 interface se0/0/0 overload
ip route 0.0.0.0 0.0.0.0 se0/0/0          ! NAT needs a default route out
!
show ip nat translations
show ip nat statistics
clear ip nat translation *
```

---

## Access Control Lists (ACLs)
- **Standard ACL** (source only): place it **close to the destination**.
- **Extended ACL** (source, destination, port): place it **close to the source**.
- One ACL **per interface, per direction, per protocol**. Every ACL ends with an implicit **deny all**.

```cisco
ip access-list extended BRANCH-OFFICES
 permit ip 172.16.7.0 0.0.0.3 any
 permit ip 172.16.2.0 0.0.0.255 host 172.31.5.4
 permit tcp any any eq 443
!
interface fa0/1/0
 ip access-group BRANCH-OFFICES in
show ip access-lists
```

Further reading: **GRE tunnels** and **IPsec** site-to-site VPNs.

---

## IPv6
```cisco
ipv6 unicast-routing
interface gi0/1
 ipv6 address 2001:db8::1/64
 no shutdown
show ipv6 interface brief
```

---

## Device hardening checklist
```cisco
enable secret <STRONG-PASSWORD>
service password-encryption
username admin secret <STRONG-PASSWORD>
line console 0
 login local
line vty 0 15
 transport input ssh
 login local
line aux 0
 no exec
banner motd # Authorised access only. #
no cdp run
no ip http server
no ip http secure-server
no service tcp-small-servers
no service udp-small-servers
logging host <SYSLOG-SERVER-IP>
logging trap warnings
ntp server <NTP-SERVER-IP>
! SNMP: prefer SNMPv3 with authPriv. Never leave a v2c RW community in place.
snmp-server group ADMINS v3 priv
snmp-server user snmpadmin ADMINS v3 auth sha <AUTH-PASS> priv aes 128 <PRIV-PASS>
```

---

## Cisco ASA: SSH access
```cisco
username admin password <STRONG-PASSWORD> privilege 15
aaa authentication ssh console LOCAL
crypto key generate rsa modulus 2048
ssh version 2
ssh 10.1.1.1 255.255.255.255 inside     ! only allow this management host
ssh timeout 5
```

---

## VyOS router
- Download: https://vyos.net/get/ (rolling release ISOs)
- Cheat sheet: https://github.com/bertvv/cheat-sheets/blob/master/docs/VyOS.md
- Default login on the live ISO: `vyos` / `vyos`. **Change it straight away.**

```bash
install image                 # install to disk, accept the defaults
configure

set system host-name RTR-VYOS

set interfaces ethernet eth2 address 25.25.25.2/30
set interfaces ethernet eth2 description 'Connection to WAN'
set interfaces ethernet eth3 address 192.168.200.254/24
set interfaces ethernet eth3 description 'Connection to LAN B'

set protocols ospf area 0 network 192.168.200.0/24
set protocols ospf area 0 network 25.25.25.0/30

# DHCP (VyOS 1.3 syntax; 1.4+ adds subnet-id and "option" keywords)
set service dhcp-server shared-network-name LANB subnet 192.168.200.0/24 default-router 192.168.200.254
set service dhcp-server shared-network-name LANB subnet 192.168.200.0/24 name-server 192.168.100.1
set service dhcp-server shared-network-name LANB subnet 192.168.200.0/24 domain-name 'lanb.lan'
set service dhcp-server shared-network-name LANB subnet 192.168.200.0/24 lease 86400
set service dhcp-server shared-network-name LANB subnet 192.168.200.0/24 range 0 start 192.168.200.10
set service dhcp-server shared-network-name LANB subnet 192.168.200.0/24 range 0 stop 192.168.200.200

set system login user <USERNAME> authentication plaintext-password '<STRONG-PASSWORD>'

commit
save
exit

show interfaces
show ip ospf neighbor
show dhcp server leases
```

---
⬅️ [Back to course home](../../README.md) · 🧠 [Take the quiz](QUIZ.md)
