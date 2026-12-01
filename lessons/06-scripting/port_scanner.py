#!/usr/bin/env python3
"""
Simple TCP port scanner - Cyber Core Skills Course, Lesson 6.

Usage:
    python3 port_scanner.py <target> [start_port] [end_port]

Example:
    python3 port_scanner.py scanme.nmap.org 20 100

Only scan systems you own or have written permission to test.
"""

import socket
import sys
from datetime import datetime


def scan(target_ip: str, start: int, end: int, timeout: float = 1.0) -> list[int]:
    """Try a TCP connection to each port and return the ones that accept it."""
    open_ports = []
    for port in range(start, end + 1):
        with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
            s.settimeout(timeout)
            if s.connect_ex((target_ip, port)) == 0:  # 0 means the connection worked
                print(f"[+] Port {port} is open")
                open_ports.append(port)
    return open_ports


def main() -> None:
    if len(sys.argv) not in (2, 4):
        print("Syntax: python3 port_scanner.py <target> [start_port] [end_port]")
        sys.exit(1)

    start, end = (1, 1024) if len(sys.argv) == 2 else (int(sys.argv[2]), int(sys.argv[3]))

    try:
        target_ip = socket.gethostbyname(sys.argv[1])  # translate hostname to IPv4
    except socket.gaierror:
        print("[!] Hostname could not be resolved")
        sys.exit(1)

    print("-" * 50)
    print(f"Scanning target: {target_ip} (ports {start}-{end})")
    print(f"Time started:    {datetime.now():%Y-%m-%d %H:%M:%S}")
    print("-" * 50)

    try:
        open_ports = scan(target_ip, start, end)
    except KeyboardInterrupt:
        print("\n[!] Exiting program.")
        sys.exit(0)
    except OSError as err:
        print(f"[!] Could not connect to the target: {err}")
        sys.exit(1)

    print("-" * 50)
    print(f"Done. {len(open_ports)} open port(s): {open_ports or 'none'}")


if __name__ == "__main__":
    main()
