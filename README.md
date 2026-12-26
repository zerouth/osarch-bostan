# Operating System Architecture — build log

**Student:** Bostan Temirlan  
**Group:** CYB26-6  
**Host machine:** Intel Core i5-11400H, 16 GB RAM, Windows 11  
**Hypervisor:** Oracle VirtualBox 7.x  
**Guest operating systems:** Ubuntu Server 26.04 LTS (VM "Ubuntu", hostname Innotech), Windows 11 Pro (VM "Windows", reinstalled 26.12.2026; Enterprise Evaluation before that)

---

#### Labs

| # | Topic | Folder | Status |
| :--- | :--- | :--- | :--- |
| 0 | Inventory your own machine | [labs/lab00-inventory](labs/lab00-inventory) | Submitted |
| 1 | Your first virtual machine | [labs/lab01-first-vm](labs/lab01-first-vm) | Submitted |
| 2 | A Windows guest, and a network | [labs/lab02-windows-vm](labs/lab02-windows-vm) | Submitted |
| 3 | Teardown | [labs/lab03-teardown](labs/lab03-teardown) | Submitted |
| 4 | Partition, mirror, fail, recover | [labs/lab04-storage](labs/lab04-storage) | Submitted |
| 5 | Encoding forensics | [labs/lab05-encoding](labs/lab05-encoding) | Submitted |
| 6 | Live processes and memory pressure | [labs/lab06-processes](labs/lab06-processes) | Submitted |
| 7 | CLI dojo | [labs/lab07-cli-dojo](labs/lab07-cli-dojo) | Submitted |
| 8 | Bandit and your first bash script | [labs/lab08-bandit](labs/lab08-bandit) | Submitted |
| 9 | Help-system scavenger hunt | [labs/lab09-powershell-help](labs/lab09-powershell-help) | Submitted |
| 10 | The fleet report | [labs/lab10-pipeline](labs/lab10-pipeline) | |
| 11 | One tool, two shells | [labs/lab11-two-shells](labs/lab11-two-shells) | |
| 12 | Onboarding, twice | [labs/lab12-identity](labs/lab12-identity) | |

---

#### Tickets

| # | Title | Folder | Submitted |
| :--- | :--- | :--- | :--- |
| 1 | VM build document | [tickets/ticket1-vm-build-doc](tickets/ticket1-vm-build-doc) | Submitted |
| 2 | Office hardware specification | [tickets/ticket2-office-spec](tickets/ticket2-office-spec) | Submitted |
| 3 | Network fault diagnosis | [tickets/ticket3-network-fault](tickets/ticket3-network-fault) | Submitted (pair with Nurbolat Adilkhan) |
| 4 | HR staff report script | [tickets/ticket4-hr-csv](tickets/ticket4-hr-csv) | |
| 5 | Onboarding and offboarding | [tickets/ticket5-onboarding](tickets/ticket5-onboarding) | |

---

#### Tool of the Week

Week __ — ____ : [tools/____.md](tools)

---

#### Use of AI assistants

| Assignment | Tool | What for |
| :--- | :--- | :--- |
| Ticket 1 | Gemini | Support engineer ticket analysis, structuring build documentation for non-IT users |
| Ticket 2 | Claude | Collecting Shop.kz prices, compatibility checks on PCPartPicker, builds.md / README structure and wording |
| Ticket 3 | Claude | Reading the command output layer by layer and suggesting the next check, formatting transcript-linux.md rows from my real commands and output, README / explanation.md wording |
| Lab 0 | Gemini | Command explanations, README structure and wording |
| Lab 1 | Gemini | Step-by-step VM setup guidance, README structure and wording |
| Lab 2 | Gemini | Windows guest and NAT network setup guidance, README structure and wording |
| Lab 3 | Claude | Part specs lookup, README structure and wording |
| Lab 4 | Claude | Step-by-step guidance for the commands, troubleshooting (stopped apt job), README structure and wording |
| Lab 5 | Claude | Step-by-step guidance for the commands, byte-level diagnosis check, README structure and wording |
| Lab 6 | Claude | Step-by-step guidance for the commands, troubleshooting (stress-ng SIGILL, guest freezes without swap), README structure and wording |
| Lab 7 | Claude | Which command or switch to use for each challenge, reading the errors (Notepad, robocopy log, sfc), README structure and wording |
| Lab 8 | Claude | Hints for which command fits each Bandit level, the level 12 unpacking loop, help writing and checking bandit.sh, README structure and wording |
| Lab 9 | Claude | Suggesting which help commands to run for each question, reading the output, README structure and wording |


Declaring this costs nothing. Not declaring it, when it comes up at the defence, costs the assignment.
