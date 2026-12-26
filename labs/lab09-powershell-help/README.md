# Lab 9 — The help-system scavenger hunt

Pair: solo (Bostan Temirlan) · Date: 26.12.2026 · Started 20:15 (Almaty time)

Machine: VM "Windows" (hostname WIN-BOSTAN, Windows 11 Pro, build 10.0.26300, 2048 MB RAM). Questions: PowerShell 7.7.1. CMD part: `cmd.exe`.

Before the questions I ran `Update-Help -UICulture en-US -ErrorAction SilentlyContinue` and checked it with `Get-Help Get-Process -Examples`, which showed ten numbered examples. Every path below is in [evidence/help-session.txt](evidence/help-session.txt) under the same question number.

## The fifteen questions

### Q1 — stop a service
**Answer:** `Stop-Service`. The parameter `-Force` stops it "even if that service has dependent services".  
**Path:** `Get-Command -Verb Stop` → `Get-Command *service*` → `Get-Help Stop-Service -Examples` → `Get-Help Stop-Service -Parameter Force`  
**Note:** `-Verb Stop` alone listed 18 commands. Searching by the word "service" showed the whole family together.

### Q2 — list a folder and its subfolders
**Answer:** `Get-ChildItem`, with `-Recurse`. I ran `Get-ChildItem labs\lab09-powershell-help -Recurse`, and it also listed the `evidence` subfolder.  
**Path:** `Get-Command *child*` → `Get-Help Get-ChildItem -Examples` → `Get-Help Get-ChildItem -Parameter Recurse`  

### Q3 — hidden files
**Answer:** `-Force` shows hidden items together with the normal ones. There is more than one way: `-Hidden` shows only the hidden items, and `-Attributes Hidden` (short form `H`) also selects them.  
**Path:** `Get-ChildItem $HOME` (no AppData in the list) → `Get-Help Get-ChildItem -Parameter Force` → `Get-ChildItem $HOME -Force` (AppData appears) → `Get-Help Get-ChildItem -Parameter Hidden` → `Get-ChildItem $HOME -Hidden` → `Get-Help Get-ChildItem -Parameter Attributes`  
**Note:** The help for `-Force` does not mention `-Hidden`, but the help for `-Hidden` mentions both `-Force` and `-Attributes`.

### Q4 — the 20 newest System events
**Answer:** `Get-WinEvent -LogName System -MaxEvents 20`  
**Path:** `Get-Help Get-WinEvent -Examples` → `Get-Help Get-WinEvent -Parameter MaxEvents` → `Get-Help Get-WinEvent -Parameter Oldest` → ran the command  
**Note:** The help for `-MaxEvents` does not say which events come first. The help for `-Oldest` does: by default events are returned newest first, so no sorting is needed.

### Q5 — wildcards in `Get-Process -Name`
**Answer:** Yes. The line of help is `Accept wildcard characters?  true`. The description also says "You can specify multiple process names separated by commas and use wildcard characters."  
**Path:** `Get-Help Get-Process -Parameter Name` → checked with `Get-Process -Name svc*`, which returned 40 `svchost` processes  

### Q6 — what `gci` is
**Answer:** `gci` is an alias of `Get-ChildItem`. The other aliases on my machine are `dir` and `ls`.  
**Path:** `Get-Alias gci` → `Get-Alias -Definition Get-ChildItem`  

### Q7 — cmdlets with the noun Item
**Answer:** Nine: `Clear-Item`, `Copy-Item`, `Get-Item`, `Invoke-Item`, `Move-Item`, `New-Item`, `Remove-Item`, `Rename-Item`, `Set-Item`.  
**Path:** `Get-Command -Noun Item` → `(Get-Command -Noun Item).Count` (printed `9`)  

### Q8 — Create or New
**Answer:** `New`. `Create` is not an approved verb. `Get-Verb` shows the list of approved verbs.  
**Path:** `Get-Command -Verb Create` → `Get-Command *verb*` → `Get-Help Get-Verb -Examples` → `Get-Verb -Verb Create` → `Get-Verb -Verb New`  
**Note:** Dead end first: `Get-Command -Verb Create` printed nothing, not even an error. That only shows that no command uses the verb. `Get-Verb` settled it: nothing for `Create`, and "Creates a resource" for `New`.

### Q9 — memory properties of a process
**Answer:** `WorkingSet64`, `PrivateMemorySize64`, `PagedMemorySize64`, `VirtualMemorySize64` (also `PeakWorkingSet64` and others).  
**Path:** `Get-Help Get-Process -Examples` (Example 1 says to use `Get-Member`) → `Get-Process | Get-Member -MemberType Property` → `Get-Process | Get-Member -Name *Memory*,*WorkingSet*`  
**Note:** The full property list was long, so I filtered it by name in the last step.

### Q10 — the type `Get-Service` returns
**Answer:** `System.ServiceProcess.ServiceController`  
**Path:** `Get-Service | Get-Member` → `Get-Help Get-Service -Full` (section OUTPUTS) → checked with `(Get-Service)[0].GetType().FullName`  
**Note:** `Get-Member` was misleading here. Its first line says `System.Service.ServiceController#StartupType`, which is not the name of the .NET class. Lower in the same output the property `DependentServices` has the type `System.ServiceProcess.ServiceController[]`, so I looked for a second source.

### Q11 — comparison operators
**Answer:** `about_Comparison_Operators`. The operator is `-ceq`: the topic calls it "the case-sensitive version of -eq".  
**Path:** `Get-Help about_*compar*` → `Get-Help about_Comparison_Operators` (section "Common features") → checked: `"Abc" -eq "abc"` is `True`, `"Abc" -ceq "abc"` is `False`  
**Note:** Only one topic matched the wildcard, so the first command already opened the full text and the second one was not needed.

### Q12 — does a computer answer on TCP 443
**Answer:** `Test-NetConnection example.com -Port 443` (result: `TcpTestSucceeded : True`). A second way is `Test-Connection example.com -TcpPort 443` (result: `True`).  
**Path:** `Get-Command *connection*` → `Get-Help Test-NetConnection -Examples` → `Get-Help Test-NetConnection -Parameter Port` → ran it → `Get-Help Test-Connection -Parameter TcpPort` → ran it  
**Note:** Dead end: `Get-Help Test-NetConnection -Examples` printed "Get-Help cannot find the Help files for this cmdlet", although `Update-Help` had been run. Only the parameter's syntax was available, with no description. `Test-Connection` has full help for `-TcpPort`.

### Q13 — `-WhatIf`
**Answer:** It shows what the command would do, but does not run it. The topic is `about_CommonParameters` (section "Risk management parameters").  
**Path:** `Get-Help Stop-Service -Parameter WhatIf` → `Get-Help about_*common*` → `Get-Help about_CommonParameters` → checked with `Stop-Service -Name Spooler -WhatIf`, which printed `What if: Performing the operation "Stop-Service" on target "Print Spooler (Spooler)".`  

### Q14 — write a CSV without overwriting
**Answer:** `Export-Csv`, with `-NoClobber`.  
**Path:** `Get-Command -Verb Export` → `Get-Help Export-Csv -Examples` → `Get-Help Export-Csv -Parameter NoClobber` → exported to the same file twice; the second time, with `-NoClobber`, it refused: `The file '...\svc.csv' already exists.`  
**Note:** None of the 13 examples uses `-NoClobber`. It was only in the parameter help.

### Q15 — execution policy
**Answer:** Right now it is `RemoteSigned`, set at the `LocalMachine` scope; the other scopes are `Undefined`. `Set-ExecutionPolicy` changes it, and `-Scope CurrentUser` changes it only for my user. I did not change it.  
**Path:** `Get-Command *ExecutionPolicy*` → `Get-ExecutionPolicy` → `Get-ExecutionPolicy -List` → `Get-Help Set-ExecutionPolicy -Examples` (Example 4) → `Get-Help Set-ExecutionPolicy -Parameter Scope`  

## Three of them in CMD

Full output: [evidence/cmd-equivalents.txt](evidence/cmd-equivalents.txt).

| Question | CMD command that answers it | Help I read | What I could not find |
|---|---|---|---|
| Q1 — stop a service | `net stop <service>` or `sc stop <service>` | `help` → `net help stop` → `sc stop /?` (failed) → `sc /?` | A switch like `-Force`. `net help stop` only warns that "Stopping one service can stop others", and `sc /?` describes `stop` in one line. |
| Q2 — folder and all subfolders | `dir /s` (I ran `dir /s /b`) | `help` → `dir /?` | An example. `dir /?` lists the switches but shows no complete command. |
| Q3 — hidden files | `dir /a:h` (I ran `dir /a:h %USERPROFILE%`) | `dir /?` | How to list hidden and normal files together, like `-Force`. The help says `/A` takes attributes, but not what `/A` does without one. |

I did not actually stop a service in CMD; I only read the help for it.

## Which help was harder, and why

CMD's help was harder, because it has no single set of rules. The clearest case was Q1: `dir /?` prints help, but `sc stop /?` took `/?` as the name of a service and answered `[SC] OpenService FAILED 123`, so I had to go one level up to `sc /?`, and `net` needed a third form, `net help stop`. In PowerShell the same `Get-Help <name> -Parameter <parameter>` worked for services, files, events and CSV. Finding a command by its name was also different: `Get-Command *service*` does the search, while CMD only has the `help` list to read through, and `net` is not in that list at all. The CMD help never says what a command returns, because it is only text; in PowerShell `Get-Process | Get-Member` listed every memory property for Q9. PowerShell was not perfect either: for `Test-NetConnection` it had no examples even after `Update-Help`, and in Q10 `Get-Member` showed a type name that was not the real class. The one advantage of `dir /?` was its size: all the switches fit on about one screen, while `Get-Help Get-ChildItem -Examples` ran to about 400 lines.

## What did not work the first time

- **PowerShell 5.1.** The VM opened Windows PowerShell 5.1, so I installed version 7 with `winget install --id Microsoft.PowerShell --source winget`.
- **`sc stop /?`.** It is not a help command: it tried to open a service called `/?` and gave error 123. `sc /?` worked.
- **Times in the transcript.** The VM was in the wrong time zone, so I ran `tzutil /s "Qyzylorda Standard Time"`. The PowerShell window that was already open kept showing the old zone, so times in `help-session.txt` such as 7:15 AM are 20:15 in Almaty.

## AI use

Claude suggested which help commands to run for each question and helped with the wording of this README. I ran all the commands myself in my VM, and the answers come from the local help and output saved in `evidence/`. No web search was used for the answers.

## Evidence

- [evidence/help-session.txt](evidence/help-session.txt) — PowerShell transcript: every command and its output for Q1–Q15
- [evidence/cmd-equivalents.txt](evidence/cmd-equivalents.txt) — CMD help and output for Q1, Q2 and Q3
