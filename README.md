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
| Ticket 1 | Gemini | Helped me understand the ticket and plan a build document that non-IT people can follow |
| Ticket 2 | Claude | Collected prices from Shop.kz, checked compatibility on PCPartPicker, helped write builds.md and the README |
| Ticket 3 | Claude | Read the output with me layer by layer and suggested what to check next, put my real commands and output into transcript-linux.md, helped write the README and explanation.md |
| Lab 0 | Gemini | Explained the commands, helped write the README |
| Lab 1 | Gemini | Guided me through the VM setup step by step, helped write the README |
| Lab 2 | Gemini | Guided me through the Windows guest and the NAT network, helped write the README |
| Lab 3 | Claude | Looked up part specs, helped write the README |
| Lab 4 | Claude | Gave me the commands step by step, helped with a stopped apt job, helped write the README |
| Lab 5 | Claude | Gave me the commands step by step, checked my byte-level diagnosis, helped write the README |
| Lab 6 | Claude | Gave me the commands step by step, helped with the stress-ng SIGILL error and the guest freezing without swap, helped write the README |
| Lab 7 | Claude | Suggested which command or switch fits each challenge, explained the errors (Notepad, robocopy log, sfc), helped write the README |
| Lab 8 | Claude | Gave hints about which command fits each Bandit level, helped with the level 12 unpacking loop, helped write and check bandit.sh and the README |
| Lab 9 | Claude | Suggested which help commands to run for each question, explained the output, drafted and edited the README and the comparison paragraph from my logs |


Declaring this costs nothing. Not declaring it, when it comes up at the defence, costs the assignment.
