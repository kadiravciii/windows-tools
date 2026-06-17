# KA Quick Tools

KA Quick Tools is a Windows command-line utility that bundles 30 common system maintenance, diagnostics, and networking tasks into a single, easy-to-use numbered menu. Instead of remembering individual `cmd` commands, you pick an option (1-30) and the tool runs the matching Windows command for you. The original menu is in Turkish.

The repository ships both the source script (`KA - Quick Tools.bat`) and a compiled executable (`KA - QuickTools.exe`) of the same tool.

## Features

The menu offers the following utilities:

1. **IP information** - displays IP configuration (`ipconfig`).
2. **Windows license info** - shows Windows license details (`slmgr /dli`).
3. **Nbtstat info** - lists NetBIOS names on the network (`nbtstat -n`).
4. **CPU info** - shows core CPU details: name, cores, max clock speed (`wmic cpu`).
5. **Windows install date** - shows the original Windows installation (last format) date.
6. **RAM usage** - reports free and total physical memory (`wmic OS`).
7. **System info** - shows BIOS serial number, computer name, manufacturer, and model.
8. **User accounts** - lists local user accounts (`net user`).
9. **Storage info** - shows drive size and free space (`wmic logicaldisk`).
10. **ARP table** - displays the ARP table (`arp -a`).
11. **Netstat** - shows active network connections and ports (`netstat -an`).
12. **Full IP configuration** - detailed IP config (`ipconfig /all`).
13. **Disk status** - shows logical disk status (`wmic logicaldisk`).
14. **Saved Wi-Fi passwords** - lists all saved Wi-Fi profiles and their passwords in clear text (`netsh wlan show profiles ... key=clear`).
15. **Windows update status** - lists installed updates/hotfixes (`Get-WmiObject Win32_QuickFixEngineering`).
16. **Disk scan (chkdsk)** - scans and repairs disk errors on `C:` (`chkdsk C: /f /r`). *Requires Administrator; auto-elevates.*
17. **RAM optimization** - clears temporary files from `%TEMP%`.
18. **Ping test** - tests connectivity to `google.com` (`ping`).
19. **Tracert** - traces the network route to `google.com` (`tracert`).
20. **Nslookup** - performs a DNS query for `google.com` (`nslookup`).
21. **Route table** - prints the routing table (`route print`).
22. **Release IP** - releases the current IP lease (`ipconfig /release`).
23. **Renew IP** - renews the IP lease (`ipconfig /renew`).
24. **Update group policy** - forces a group policy refresh (`gpupdate /force`).
25. **Clean temp files** - deletes temporary files to free disk space.
26. **Disable firewall** - turns off Windows Firewall for all profiles. *Requires Administrator; auto-elevates.*
27. **Enable firewall** - turns on Windows Firewall for all profiles. *Requires Administrator; auto-elevates.*
28. **Disk cleanup** - launches Windows Disk Cleanup (`cleanmgr /sagerun:1`).
29. **Repair system files** - runs System File Checker (`sfc /scannow`).
30. **Flush DNS cache** - clears the DNS resolver cache (`ipconfig /flushdns`).

After each task you can return to the main menu (`B`) or exit the program (`C`).

## Usage

This tool is **Windows-only**.

- **Run the executable:** double-click `KA - QuickTools.exe`.
- **Run the script:** open `cmd` and run `"KA - Quick Tools.bat"`, or simply double-click the `.bat` file.

At the menu, type a number from 1 to 30 and press Enter to run the corresponding tool.

Some functions require **Administrator privileges** (disk scan, enabling/disabling the firewall). The script detects this and attempts to relaunch itself elevated when needed. For best results, run the tool as Administrator.

## Note / Disclaimer

This is a personal system-maintenance utility intended for use on your **own** machine.

- Option 14 displays your saved Wi-Fi passwords in clear text. This only works for networks already saved on the current device and is meant for recovering your own credentials. Use it responsibly.
- Options that disable the firewall or modify disks/system files can affect your system's security and stability. Understand what each option does before running it.

**Security note:** as with any script downloaded from the internet, please review the source of `KA - Quick Tools.bat` before running it, and only run the `.exe` if you trust its source. Inspecting the plain-text `.bat` is the easiest way to verify exactly what the tool does.
