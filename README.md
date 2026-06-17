# Windows Batch & Utility Tools

A collection of small Windows batch/utility tools by **Kadir Avcı** ([@kadiravciii](https://github.com/kadiravciii)).

Each tool lives in its own folder and focuses on a specific purpose. Every project folder contains its own `README.md` with detailed usage instructions. These tools are intended for Windows and are shared as both source scripts and, where applicable, compiled executables.

## Projects

- **[Quick-Tools](./Quick-Tools)** - KA Quick Tools: a menu-driven Windows utility bundling 30 common system maintenance, diagnostics, and networking commands (IP info, Wi-Fi passwords, disk scan, firewall control, DNS flush, and more).

## Getting Started

### Prerequisites

- Windows 7 or later
- Administrator privileges (required for some commands)

### Installation & Usage

Each tool is provided as source batch scripts and optionally as compiled executables.

**Option A — Run the batch script directly:**
```cmd
# Navigate to the tool folder
cd Quick-Tools

# Run with administrator privileges
# Right-click cmd.exe → Run as Administrator
# Then type:
run.cmd
```

**Option B — Compile as executable (if .exe provided):**
Simply double-click the `.exe` file. No installation required — it's portable.

### Features by Tool

Navigate the menu to access:
- **System Info** — IP address, network config, system details
- **Wi-Fi Passwords** — View saved Wi-Fi credentials
- **Disk Utilities** — Scan, optimize, manage storage
- **Firewall & Security** — Enable/disable Windows Defender, manage firewall
- **Network Tools** — Ping, tracert, DNS flush, IP config reset
- **Cleanup** — Temporary files, cache, and system maintenance

See individual tool README.md for detailed command reference.
