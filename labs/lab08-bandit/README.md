# Lab 8 — Bandit 0–12, and my first bash script

Pair: solo (Temirlan Bostan) · Machine: Ubuntu 26.04.1 guest, reached over SSH from the Windows host · Date: 19–20 Dec 2026 (submitted after the 13 Dec due date)

No Bandit passwords appear anywhere in this folder. I kept them in `~/bandit-private.txt` inside the Ubuntu guest (`chmod 600`), outside the repository.

## Levels

Every level started with the same connection: `ssh banditN@bandit.labs.overthewire.org -p 2220`.

| Level | Command | Reasoning (one sentence) |
|---|---|---|
| 0 → 1 | `cat readme` | The level page says the password is in a file called readme in the home folder, and `ls` showed it. |
| 1 → 2 | `cat ./-` | A plain `-` means "standard input" to `cat`, so I gave a path starting with `./` to make `-` a file name. |
| 2 → 3 | `cat ./"--spaces in this filename--"` | The name has spaces and starts with `--`, so the quotes keep it one word and `./` stops `cat` reading it as an option. |
| 3 → 4 | `ls -la inhere`, then `cat inhere/...Hiding-From-You` | The goal said the file is hidden; names starting with a dot are not shown by plain `ls`, so `ls -la` revealed it. |
| 4 → 5 | `file inhere/*`, then `cat inhere/-file07` | Only one file is human-readable, and `file` showed that only `-file07` was `ASCII text`; the others were `data`. |
| 5 → 6 | `find inhere -type f -size 1033c ! -executable`, then `cat inhere/maybehere07/.file2` | The goal gave the file's properties (1033 bytes, not executable), and `find` can search by exactly those properties, which left one file. |
| 6 → 7 | `find / -user bandit7 -group bandit6 -size 33c 2>/dev/null`, then `cat /var/lib/dpkg/info/bandit7.password` | The file can be anywhere on the server but has a known owner, group and size; `2>/dev/null` hides the "Permission denied" lines so only the match is left. |
| 7 → 8 | `grep millionth data.txt` | The password is on the line next to the word "millionth", and `grep` prints only lines that contain that word. |
| 8 → 9 | `sort data.txt \| uniq -u` | The password is the only line that appears once; `uniq` only compares neighbouring lines, so I sorted first and `-u` kept the unique one. |
| 9 → 10 | `strings data.txt \| grep "==="` | The file is mostly binary, so `strings` pulls out the readable parts and `grep` keeps the ones after several `=` signs, as the goal said. |
| 10 → 11 | `base64 -d data.txt` | The goal said the data is base64-encoded, and `base64 -d` decodes it. |
| 11 → 12 | `tr 'A-Za-z' 'N-ZA-Mn-za-m' < data.txt` | Every letter is rotated by 13 positions (ROT13), so `tr` maps each letter back by the same 13. |
| 12 → 13 | `xxd -r data.txt > data`, then a loop: `file` → `gunzip` / `bunzip2` / `tar xf` until `ASCII text` | The file is a hexdump of a file compressed many times, so I reversed the hexdump and then used `file` before every step to choose the right unpacker. |

Level 12 details. I worked in a temporary folder (`cd "$(mktemp -d)"`), because I cannot write to my home folder on the server. After `xxd -r`, `file` showed these layers in order: gzip → bzip2 → gzip → tar → tar → bzip2 → tar → gzip → ASCII text. That is eight compressed layers before the text, so instead of typing eight rounds by hand I used one loop:

```bash
while true; do t=$(file -b data); echo ">> $t"; case "$t" in
  gzip*)  mv data d.gz && gunzip d.gz && mv d data;;
  bzip2*) mv data d.bz2 && bunzip2 d.bz2 && mv d data;;
  *tar*)  f=$(tar xf data -v) && mv "$f" data;;
  ASCII*) cat data; break;;
  *) break;;
esac; done
```

## The script

[scripts/bandit.sh](scripts/bandit.sh) automates the one command I typed at every level: the `ssh … -p 2220` connection, where only the user name changes. The level-specific commands are different every time, so they stay manual.

How to call it: `./scripts/bandit.sh <level>`, for example `./scripts/bandit.sh 5` connects as `bandit5`.

What it checks, and why:

| Check | Why | Exit code |
|---|---|---|
| exactly one argument (`$# -ne 1`) | without a level number there is no user name to build | 1 |
| the argument is digits only (`=~ ^[0-9]+$`) | `bandit` + `abc` is not a real user; better to stop with a clear message than let SSH fail | 2 |
| the number is 0–34 (`10#$level > 34`) | Bandit has levels 0 to 34; `10#` makes bash read `08` as eight instead of an invalid octal number | 3 |

All three messages go to standard error (`>&2`) and exit with a non-zero code. The script starts with `#!/usr/bin/env bash` and `set -euo pipefail`, quotes every variable, and stores no password: SSH asks for it, and I paste it from my private file.

## What did not work the first time

- **Level 2:** I typed `cat ./` and pressed Enter instead of Tab, and got `cat: ./: Is a directory`. `./` alone is the current folder, not a file. I then typed the full name in quotes.
- **Level 11:** I ran `cat >> ~/bandit-private.txt` to save the next password while I was still logged in to the Bandit server, and got `Permission denied`: I cannot write to the home folder on the server, and it is not my private file anyway. I typed `exit` first, checked that the prompt said `bostan@Innotech`, and saved it there.
- **Saving passwords:** once I copied a command from my notes after copying a password, so the clipboard held the command and I pasted that instead of the password. After that I typed short commands by hand and copied the password last.

## Evidence

- [evidence/script-run-no-argument.txt](evidence/script-run-no-argument.txt): the refusal. With no argument the script prints the usage line and exits with code 1.
- [evidence/script-run-level-5.txt](evidence/script-run-level-5.txt): a real run, `./scripts/bandit.sh 5`, recorded with `script`; it logs in and `whoami` answers `bandit5`. The password prompt line stays empty: SSH does not echo the password to the screen, and `script` records only what appears on the screen.
- [evidence/script-run-level-0.txt](evidence/script-run-level-0.txt): a second level, `./scripts/bandit.sh 0`; `whoami` answers `bandit0` (the brief asks for two different levels).
- [evidence/shellcheck-clean.txt](evidence/shellcheck-clean.txt): `shellcheck scripts/bandit.sh` prints nothing and exits with code 0, so there are no findings.

Before committing I checked that no saved password appears in any evidence file: `grep -F -f <(cut -d' ' -f2 ~/bandit-private.txt) evidence/*` found nothing.
