# Lab 7 — CLI dojo

Pair: Bostan Temirlan (No Pair) · Date: 08.12.2026 · Started: 22:01 · Finished: 22:18

Machine: VM "Windows" (hostname LAB02-WINDOWS, Windows 11 Enterprise Evaluation, build 10.0.26300, 2048 MB, 2 vCPU) on the host Acer Nitro AN515-57 (16 GB RAM: a second 8 GB module was added on 08.12.2026). Everything was done in the **Command Prompt** (`cmd.exe`, prompt `C:\dojo>`, no `PS`), in Windows Terminal. Challenges 18 and 20 were done in a second Command Prompt opened as Administrator. No graphical tool was used to find any answer.

Times are the output of `time /t` typed right after each challenge (the full console text is in [evidence/console-normal.txt](evidence/console-normal.txt) and [evidence/console-admin.txt](evidence/console-admin.txt)).

## Table

| # | Challenge | Command | Time |
|---|-----------|---------|------|
| 1 | Print the current folder | `cd` | 22:01 |
| 2 | Create `C:\dojo\a\b\c` with one command | `mkdir C:\dojo\a\b\c` | 22:01 |
| 3 | Write today's date into `C:\dojo\info.txt` | `date /t > C:\dojo\info.txt` | 22:02 |
| 4 | Append the computer name, print the file | `echo %COMPUTERNAME% >> C:\dojo\info.txt` then `type C:\dojo\info.txt` | 22:02 |
| 5 | Home folder and computer name from environment variables | `echo %USERPROFILE% %COMPUTERNAME%` | 22:02 |
| 6 | Every `.exe` in System32 starting with "net" | `dir C:\Windows\System32\net*.exe` | 22:03 |
| 7 | Count the `.dll` files in System32 | `dir /b C:\Windows\System32\*.dll \| find /c /v ""` | 22:03 |
| 8 | Only the IPv4 address and default gateway lines | `ipconfig \| findstr "IPv4 Gateway"` | 22:03 |
| 9 | MAC address of the network adapter | `getmac` | 22:04 |
| 10 | Ping the default gateway exactly two times | `ping -n 2 10.0.2.1` | 22:04 |
| 11 | IP of ubuntu.com and which DNS server answered | `nslookup ubuntu.com` | 22:04 |
| 12 | Route to 8.8.8.8 without name lookups | `tracert -d 8.8.8.8` | 22:05 |
| 13 | Which PID is listening on port 135 | `netstat -ano \| findstr :135` | 22:05 |
| 14 | Turn that PID into a program name | `tasklist /fi "PID eq 584"` | 22:06 |
| 15 | Start a program, then end it from the command line | `charmap` then `taskkill /im charmap.exe` (Notepad would not start, see below) | 22:07 |
| 16 | Every `svchost.exe` with the services inside it | `tasklist /svc /fi "imagename eq svchost.exe"` | 22:08 |
| 17 | Files in `C:\Windows\Logs` (and below) changed in the last 7 days | `forfiles /p C:\Windows\Logs /s /d +12/01/2026 /c "cmd /c echo @fdate @path"` | 22:09 |
| 18 | When this machine last booted, one line (Administrator) | `systeminfo \| find "System Boot Time"` | 22:12 |
| 19 | Mirror `C:\dojo` to `C:\dojo-copy`, skip `*.txt`, write a log | `robocopy C:\dojo C:\dojo-copy /MIR /XF *.txt /LOG:%USERPROFILE%\dojo-robocopy.log` | 22:11 |
| 20 | Check protected system files without repairing (Administrator) | `sfc /verifyonly` | 22:18 |

**Solved: 20 of 20.** Challenge 19 was solved before 18 because 18 needed the Administrator window.

### What the answers were

```
3, 4   type C:\dojo\info.txt          ->  Tue 12/08/2026 / LAB02-WINDOWS
5      C:\Users\bostan LAB02-WINDOWS
6      11 files: net.exe, net1.exe, netbtugc.exe, netcfg.exe, NetCfgNotifyObjectHost.exe,
       NetEvtFwdr.exe, NetHost.exe, netiougc.exe, Netplwiz.exe, netsh.exe, NETSTAT.EXE
7      3441
8      IPv4 Address . . . : 10.0.2.4   /   Default Gateway . . . : 10.0.2.1
9      08-00-27-F0-75-77
10     Sent = 2, Received = 2, Lost = 0 (0% loss)
11     Server: one.one.one.one, Address: 1.1.1.1  ->  ubuntu.com = 185.125.190.20, .21, .29
12     1  95 ms  95 ms  95 ms  8.8.8.8   (one hop, see below)
13     TCP 0.0.0.0:135 ... LISTENING 584
14     svchost.exe  584  Services
15     SUCCESS: Sent termination signal to the process "charmap.exe" with PID 6028.
18     System Boot Time:  12/8/2026, 9:57:03 PM
20     Windows Resource Protection did not find any integrity violations.
```

**What the result of 20 means:** `sfc /verifyonly` compared every protected Windows system file with the known good version and found none that was missing, changed or corrupted. Because of `/verifyonly` it only checked and repaired nothing; `sfc /scannow` would check and repair.

**One more thing from 16:** PID 584 from challenge 13 appears in the list as `svchost.exe 584 RpcEptMapper, RpcSs`. Port 135 is the RPC Endpoint Mapper, so challenges 13, 14 and 16 agree with each other.

## Read the help

- **17: `forfiles /?`** — the switch that selects by date is **`/D`**. The help says it "selects files with a last modified date greater than or equal to (+) ... the specified date using the "MM/dd/yyyy" format". So `/D +12/01/2026` means "changed on 01.12.2026 or later", which on 08.12 is the last 7 days. `/S` goes into subfolders, `/P` sets the folder, `/C` runs a command per file (`@fdate`, `@path`). The help also shows that `/D -7` would be the opposite: files changed 7 or more days ago.
- **19: `robocopy /?`** — the three switches are **`/MIR`** ("MIRror a directory tree (equivalent to /E plus /PURGE)"), **`/XF file [file]...`** ("eXclude Files matching given names/paths/wildcards") and **`/LOG:file`** ("output status to LOG file"). The log shows `Exc Files : *.txt`, 5 directories copied and 1 file (`info.txt`, 33 bytes) skipped; `dir /s /b C:\dojo-copy` lists only `a`, `a\b`, `a\b\c` and `evidence`.

## Five hardest

[evidence/output-for-five-hardest.txt](evidence/output-for-five-hardest.txt) — output of challenges **13, 16, 17, 19 and 20**, each run again and appended with `>>` under a header line (`=== 13: ... ===`). For 19 the file holds the robocopy log (`type %USERPROFILE%\dojo-robocopy.log >> ...`); for 20 `sfc /verifyonly` was run again from the Administrator window.

## What did not work the first time

1. **15 — Notepad would not start.** `notepad`, `C:\Windows\notepad.exe` and `start notepad` all answered `The system cannot execute the specified program.` `where notepad` found three files, including `C:\Users\bostan\AppData\Local\Microsoft\WindowsApps\notepad.exe`, which is the alias of the Microsoft Store version of Notepad; on recent Windows 11 builds the `notepad.exe` files in `C:\Windows` and `System32` probably only hand over to that app. Most likely the Store app is not installed or not registered in this evaluation image, but I did not confirm that. I did the same exercise with another built-in program that starts with one word: `charmap`, then `taskkill /im charmap.exe`.
2. **14 — first try with the example PID.** I typed `tasklist /fi "PID eq 1234"` from an example instead of the real PID and got `INFO: No tasks are running which match the specified criteria.` With the PID from challenge 13, `tasklist /fi "PID eq 584"`, it showed `svchost.exe`.
3. **19 — the log file could not be created in `C:\`.** `robocopy ... /LOG:C:\dojo-robocopy.log` failed twice with `ERROR 5 (0x00000005) Opening Log File C:\dojo-robocopy.log  Access is denied.` and then `Invalid Parameter #6`. A normal (non-Administrator) user cannot create files in the root of the system drive. With the log in my profile folder, `/LOG:%USERPROFILE%\dojo-robocopy.log`, it worked.
4. **20 — first run in the normal window.** `sfc /verifyonly` answered `You must be an administrator running a console session in order to use the sfc utility.` In the Administrator window it ran to 100%.
5. **12 — only one hop.** `tracert -d 8.8.8.8` showed `1  95 ms  95 ms  95 ms  8.8.8.8` and nothing in between. The VM is behind a VirtualBox NAT Network; most likely VirtualBox answers for the whole path itself instead of passing the real hops back, so the internet looks like one hop. I have not confirmed this. Not an error in the command, but not the route I expected.
6. **Before the lab: the VM showed only a black screen.** After I raised the Windows VM from 2048 MB to 4096 MB it would not boot (black window, CPU 0%). Back at 2048 MB it started normally, so the lab was done with 2048 MB.

## AI use

Claude (Anthropic): explained what each challenge needed and which command or switch to try, helped read the errors above, and wrote this README from my console output. Every command in the table was typed and run by me in the VM; the times and outputs are copied from the console, not reconstructed.

## Evidence

- [evidence/output-for-five-hardest.txt](evidence/output-for-five-hardest.txt) — output of challenges 13, 16, 17, 19 and 20, made with `>>`, a header line before each
- [evidence/console-normal.txt](evidence/console-normal.txt) — the full text of the normal Command Prompt window: every command of challenges 1–19 with `time /t` after it, the help pages for 17 and 19, and the failed tries listed above
- [evidence/console-admin.txt](evidence/console-admin.txt) — the Administrator window: challenges 18 and 20 with their times
