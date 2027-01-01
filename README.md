<div align="center">

# CodexBD-multi-tools

**A fast, zero-dependency, 50-in-1 Termux & Linux CLI diagnostic suite with a custom sniper-rifle prompt and 3-stage tool launch animations.**

![Python](https://img.shields.io/badge/Python-3.8%2B-00d9ff?style=for-the-badge&logo=python&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-Termux%20%7C%20Linux-00ff99?style=for-the-badge&logo=linux&logoColor=black)
![Dependencies](https://img.shields.io/badge/Dependencies-None%20(stdlib)-yellow?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-magenta?style=for-the-badge)

</div>

---

## Quick Install (One Command)

Run this single command in **Termux** or **Linux** to install and launch `lens`:

```bash
curl -fsSL [https://raw.githubusercontent.com/codexbd04/CodexBD-multi-tools/main/CodexBD-multi-tools](https://raw.githubusercontent.com/codexbd04/CodexBD-multi-tools/main/CodexBD-multi-tools) -o ~/CodexBD-multi-tools && chmod +x ~/CodexBD-multi-tools && (grep -q "alias lens=" ~/.bashrc 2>/dev/null || echo "alias lens='python3 ~/CodexBD-multi-tools'" >> ~/.bashrc) && python3 ~/CodexBD-multi-tools
