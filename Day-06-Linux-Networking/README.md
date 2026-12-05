# Day 06 – Linux Networking Fundamentals

[⬅️ Day 05](../Day-05-Process-Management/README.md) | [🏠 Main README](../README.md) | [Day 07 ➡️](../Day-07-Package-Management/README.md)

## Overview

On Day 6 I learned the **networking basics** every DevOps engineer needs: how to find my IP address, list network interfaces, test connectivity, resolve domain names (DNS), read the routing table, see which ports are listening, and send HTTP requests from the terminal.

## Learning Objectives

- Find my machine's IP addresses
- List network interfaces and their state
- Test whether a remote host is reachable
- Understand DNS and look up domain names
- Read the routing table and find the default gateway
- See which ports are open and listening
- Inspect HTTP response headers from the terminal

## Topics Covered

| Topic | Description |
| --- | --- |
| IP addresses | A unique address for a device on a network (e.g. `192.168.x.x` on a home network). |
| Network interfaces | The "network cards" of the system: `lo` (loopback), Ethernet, Wi-Fi, etc. |
| Connectivity testing | `ping` checks whether a host replies and how long it takes. |
| DNS resolution | DNS translates names like `google.com` into IP addresses. |
| Routing tables | Rules that decide where network traffic goes. The **default route** points to the gateway (router). |
| Listening ports | Services wait for connections on ports (e.g. 22 SSH, 80 HTTP, 443 HTTPS). |
| HTTP requests | `curl` talks to web servers directly from the terminal. |

## Installation

Some tools are not installed by default, so I installed them first:

```bash
sudo apt update
sudo apt install traceroute dnsutils curl wget
```

| Package | Provides |
| --- | --- |
| `traceroute` | `traceroute`: shows each hop on the path to a host |
| `dnsutils` | `dig` and `nslookup`: DNS lookup tools |
| `curl` | `curl`: transfers data from or to a server (HTTP, etc.) |
| `wget` | `wget`: downloads files from the web |

## Commands Practiced

### 1. `ip addr` – show IP addresses

```bash
ip addr
```

Lists every network interface with its IP addresses. Look for `inet` (IPv4) and `inet6` (IPv6). `lo` is the loopback interface (`127.0.0.1`), which the machine uses to talk to itself.

### 2. `hostname -I` – just my IP addresses

```bash
hostname -I
```

A quick way to print only the machine's IP addresses, without all the other details.

### 3. `ip link` – list network interfaces

```bash
ip link
```

Shows each interface and whether it is `UP` or `DOWN`, plus its MAC address (`link/ether`).

### 4. `ping -c 4 google.com` – test connectivity

```bash
ping -c 4 google.com
```

- Sends ICMP echo requests to `google.com` and waits for replies.
- `-c 4` stops after **4** packets (without it, `ping` runs until `Ctrl+C`).
- The summary shows packet loss and round-trip time. `0% packet loss` means the connection works.

### 5. `nslookup google.com` – simple DNS lookup

```bash
nslookup google.com
```

Asks the DNS server for the IP address(es) of `google.com`. Shows which DNS server answered and the resolved addresses.

### 6. `dig google.com` – detailed DNS query

```bash
dig google.com
```

A more detailed DNS tool. The `ANSWER SECTION` shows the records (e.g. `A` records with IPv4 addresses), and the footer shows the query time and the DNS server used.

### 7. `ip route` – routing table

```bash
ip route
```

Shows how traffic is routed. The line starting with `default via ...` shows the **default gateway**: where traffic goes when no more specific route matches (usually your router).

### 8. `ss -tuln` – listening ports

```bash
ss -tuln
```

| Option | Meaning |
| --- | --- |
| `-t` | TCP sockets |
| `-u` | UDP sockets |
| `-l` | Only **listening** sockets |
| `-n` | Show numbers (ports/IPs) instead of names |

Useful for checking whether a service (like a web server or database) is running and listening on the expected port.

### 9. `curl -I https://google.com` – HTTP headers

```bash
curl -I https://google.com
```

- `-I` asks only for the **headers** of the response (no page body).
- The first line shows the HTTP version and **status code**, e.g. `200` OK or `301` redirect.
- Headers like `content-type`, `date`, and `server` give information about the response.

## Practical Implementation

My Day 6 session, in order:

```bash
sudo apt update
sudo apt install traceroute dnsutils curl wget

ip addr
hostname -I
ip link
ping -c 4 google.com
nslookup google.com
dig google.com
ip route
ss -tuln
curl -I https://google.com
```

In a later session I also tried `traceroute google.com` to see the route (hops) my packets take to reach Google.

## Mini Project

No separate mini project on Day 6. The hands-on session above walks through a full basic network check: **interface → IP → connectivity → DNS → routing → ports → HTTP**.

> 💡 This order is also a good troubleshooting checklist: when "the internet doesn't work", check each layer one by one.

## What I Learned

- `ip addr`, `ip link`, and `ip route` are the modern tools for inspecting the network.
- `ping` tests reachability; `nslookup` and `dig` test DNS.
- The default route in `ip route` shows my gateway.
- `ss -tuln` tells me which services are listening on which ports.
- `curl -I` is a quick way to check whether a website responds and with which status code.

## Challenges Faced

| Problem | What happened | Fix / lesson |
| --- | --- | --- |
| `nslookup google.co` | Typo in the domain name | Corrected it to `google.com`. DNS looks up exactly what you type |
| `ip addr hostname -I` | Tried to combine two separate commands into one | Ran them separately: `ip addr` and `hostname -I` |

## Conclusion

Day 6 gave me a practical view of how my computer connects to the internet. I can now check IP addresses, test connectivity, look up DNS records, read the routing table, and inspect open ports and HTTP responses. These skills will be important for troubleshooting servers and applications in DevOps.

---

[⬅️ Day 05](../Day-05-Process-Management/README.md) | [🏠 Main README](../README.md) | [Day 07 ➡️](../Day-07-Package-Management/README.md)
