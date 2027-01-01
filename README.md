<div align="center">

# CodexBD-multi-tools

**A fast, zero-dependency, 50-in-1 Termux & Linux CLI diagnostic suite with a custom sniper-rifle prompt and 3-stage tool launch animations.**

![Python](https://img.shields.io/badge/Python-3.8%2B-00d9ff?style=for-the-badge&logo=python&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-Termux%20%7C%20Linux-00ff99?style=for-the-badge&logo=linux&logoColor=black)
![Dependencies](https://img.shields.io/badge/Dependencies-None%20(stdlib)-yellow?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-magenta?style=for-the-badge)

</div>

---

## Features

- **50 Standalone Tools** organized cleanly into **10 Categories** (`01`–`50`)
- **Zero External Dependencies** — built purely with the Python standard library
- **Custom `CodexBD` Rifle Prompt** tuned to fit narrow mobile Termux screens without wrapping
- **3-Stage Loading Animation** before launching any tool (`SCOPE` -> `DECRYPT` -> `CHAMBER`)
- **Built-in English Guidelines** (`Purpose` & `Usage`) displayed inside every tool
- **Responsive 2-Column Matrix Menu** with clean ANSI color coding

---

## Categories Overview

| # | Category | Tools |
|---|---|---|
| `01` | **Code Forensics** | Dead Flag Hunter, Schema Drift Radar, Import Cycle Mapper, Regex Group X-Ray, Syntax Gate PY |
| `02` | **Network & Payload** | Banner Grabber Lite, Redirect Chain X-Ray, Payload Shrinker, HTTP Status Probe, Latency Ping X |
| `03` | **Config & Secrets** | Entropy Key Scout, Env Key Diff, JWT Expiry Check, Secret Noise Meter, Dotenv Lint |
| `04` | **Repo & Hygiene** | Giant Blob Hunt, Duplicate Hash Radar, Broken Symlink Scan, Line Dedupe Sort, Empty File Sweep |
| `05` | **Web & Headers** | CORS Header Probe, TLS Cipher Peek, Robots & Sitemap, Port Knock Sim, Sec Headers Score |
| `06` | **Data & Craft** | ANSI Palette Forge, Slug & ID Forge, JSON Path Query, Base Converter X, UUID Forge |
| `07` | **Encoding & Crypto** | Base64 X-Ray, URL Codec X, Multi Hash X, CRC Checksum X, Hex ASCII Flip |
| `08` | **Log & Text Ops** | Freq Word Map, IP Extractor, Email & URL Grep, Line Slice X, Trim Space X |
| `09` | **DNS & Socket** | DNS Record X, Reverse PTR Peek, Port Range Scan, CIDR Host Calc, Hostname Info |
| `10` | **Termux & Runtime** | Env Var Filter, PATH Audit, Disk Stat X, PY Modules, UTC & Epoch |

---

## Installation (Termux / Linux)

### Option 1: Automatic Install
```bash
git clone [https://github.com/codex1971/CodexBD-multi-tools.git](https://github.com/codex1971/CodexBD-multi-tools.git)
cd CodexBD-multi-tools
chmod +x install.sh
./install.sh
