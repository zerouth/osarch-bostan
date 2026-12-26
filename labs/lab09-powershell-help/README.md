# Lab 9 — The help-system scavenger hunt

Pair: solo (Bostan Temirlan) · Date: 26.12.2026 · Started 20:15 (Almaty time)

Machine: VM "Windows" (hostname WIN-BOSTAN, Windows 11 Pro, build 10.0.26300, 2048 MB RAM). The questions are done in PowerShell 7.7.1 and the last part in `cmd.exe`.

Before starting the transcript I ran `Update-Help -UICulture en-US -ErrorAction SilentlyContinue`. Then `Get-Help Get-Process -Examples` showed ten examples, so the help was installed. The commands from every path are in [evidence/help-session.txt](evidence/help-session.txt) under the same question number. The second half of Q10 is at the end of that file, under `# Q10 again`.

## The fifteen questions

### Q1 — stop a service
**Answer:** `Stop-Service`. With `-Force` it stops a service "even if that service has dependent services".  
**Path:** `Get-Command -Verb Stop` → `Get-Command *service*` → `Get-Help Stop-Service -Examples` → `Get-Help Stop-Service -Parameter Force`  
**Note:** `-Verb Stop` gave 18 commands, most of them about other things. `*service*` was a better search.

### Q2 — list a folder and its subfolders
**Answer:** `Get-ChildItem`, and `-Recurse` makes it go into every subfolder. I ran `Get-ChildItem labs\lab09-powershell-help -Recurse` and it listed the `evidence` folder too.  
**Path:** `Get-Command *child*` → `Get-Help Get-ChildItem -Examples` → `Get-Help Get-ChildItem -Parameter Recurse`

### Q3 — hidden files
**Answer:** `-Force` shows hidden files along with the normal ones. There are other ways: `-Hidden` shows hidden items only, and so does `-Attributes Hidden` (or just `H`).  
**Path:** `Get-ChildItem $HOME` (no AppData) → `Get-Help Get-ChildItem -Parameter Force` → `Get-ChildItem $HOME -Force` (now AppData is there) → `Get-Help Get-ChildItem -Parameter Hidden` → `Get-ChildItem $HOME -Hidden` → `Get-Help Get-ChildItem -Parameter Attributes`  
**Note:** The help for `-Hidden` mentions the other two ways. The help for `-Force` doesn't mention them.

### Q4 — the 20 newest System events
**Answer:** `Get-WinEvent -LogName System -MaxEvents 20`  
**Path:** `Get-Help Get-WinEvent -Examples` → `Get-Help Get-WinEvent -Parameter MaxEvents` → `Get-Help Get-WinEvent -Parameter Oldest` → ran the command  
**Note:** The parameter help for `-MaxEvents` doesn't say which events come first. The help for `-Oldest` says the default order is newest first, so I didn't need to sort anything.

### Q5 — wildcards in `Get-Process -Name`
**Answer:** Yes. The help line is `Accept wildcard characters?  true`. The description says the same: "You can specify multiple process names separated by commas and use wildcard characters."  
**Path:** `Get-Help Get-Process -Parameter Name` → tried `Get-Process -Name svc*` and got 40 `svchost` processes

### Q6 — what `gci` is
**Answer:** An alias of `Get-ChildItem`. On my machine the same command also has the aliases `dir` and `ls`.  
**Path:** `Get-Alias gci` → `Get-Alias -Definition Get-ChildItem`

### Q7 — cmdlets with the noun Item
**Answer:** There are nine: `Clear-Item`, `Copy-Item`, `Get-Item`, `Invoke-Item`, `Move-Item`, `New-Item`, `Remove-Item`, `Rename-Item`, `Set-Item`.  
**Path:** `Get-Command -Noun Item` → `(Get-Command -Noun Item).Count` (printed `9`)

### Q8 — Create or New
**Answer:** `New`. `Create` is not in the list of approved verbs, and `Get-Verb` is the command that shows this list.  
**Path:** `Get-Command -Verb Create` → `Get-Command *verb*` → `Get-Help Get-Verb -Examples` → `Get-Verb -Verb Create` → `Get-Verb -Verb New`  
**Note:** The first command was a dead end. It printed nothing, not even an error, and that only means no command here uses `Create`. `Get-Verb` gave the real answer: nothing for `Create`, "Creates a resource" for `New`.

### Q9 — memory properties of a process
**Answer:** `WorkingSet64`, `PrivateMemorySize64`, `PagedMemorySize64` and `VirtualMemorySize64`. There are more, for example `PeakWorkingSet64`.  
**Path:** `Get-Help Get-Process -Examples` (Example 1 says to use `Get-Member`) → `Get-Process | Get-Member -MemberType Property` → `Get-Process | Get-Member -Name *Memory*,*WorkingSet*`  
**Note:** The full list of properties is long, so the last command filters it by name.

### Q10 — the type `Get-Service` returns
**Answer:** `System.ServiceProcess.ServiceController`  
**Path:** `Get-Service | Get-Member` → `Get-Help Get-Service -Full` (section OUTPUTS) → checked with `(Get-Service)[0].GetType().FullName`  
**Note:** `Get-Member` can confuse you here. Its first line says `System.Service.ServiceController#StartupType`, and that is not the .NET class. But further down, `DependentServices` has the type `System.ServiceProcess.ServiceController[]`. The two names didn't match, so I checked the full help.

### Q11 — comparison operators
**Answer:** The topic is `about_Comparison_Operators` and the operator is `-ceq`, "the case-sensitive version of -eq".  
**Path:** `Get-Help about_*compar*` → `Get-Help about_Comparison_Operators` (section "Common features") → tried both: `"Abc" -eq "abc"` is `True`, `"Abc" -ceq "abc"` is `False`  
**Note:** Only one topic matched the wildcard, so the first command opened the whole text at once. The second one was extra.

### Q12 — does a computer answer on TCP 443
**Answer:** `Test-NetConnection example.com -Port 443`. I got `TcpTestSucceeded : True`. `Test-Connection example.com -TcpPort 443` also works and just prints `True`.  
**Path:** `Get-Command *connection*` → `Get-Help Test-NetConnection -Examples` → `Get-Help Test-NetConnection -Parameter Port` → ran it → `Get-Help Test-Connection -Parameter TcpPort` → ran it  
**Note:** Another dead end: for the examples of `Test-NetConnection` I got "Get-Help cannot find the Help files for this cmdlet", even though I had run `Update-Help`. For `-Port` there was only the syntax with no description. The help for `Test-Connection -TcpPort` is complete.

### Q13 — `-WhatIf`
**Answer:** It shows what the command would do and doesn't run it. The topic is `about_CommonParameters`, section "Risk management parameters".  
**Path:** `Get-Help Stop-Service -Parameter WhatIf` → `Get-Help about_*common*` → `Get-Help about_CommonParameters` → tried `Stop-Service -Name Spooler -WhatIf`, which printed `What if: Performing the operation "Stop-Service" on target "Print Spooler (Spooler)".`

### Q14 — write a CSV without overwriting
**Answer:** `Export-Csv` with `-NoClobber`.  
**Path:** `Get-Command -Verb Export` → `Get-Help Export-Csv -Examples` → `Get-Help Export-Csv -Parameter NoClobber` → exported to the same file twice. The second time I added `-NoClobber` and got the error `The file '...\svc.csv' already exists.`  
**Note:** The help has 13 examples and none of them uses `-NoClobber`. I found it in the parameter help.

### Q15 — execution policy
**Answer:** On my machine it is `RemoteSigned`. It is set for `LocalMachine`, and all the other scopes are `Undefined`. `Set-ExecutionPolicy` changes it, and `-Scope CurrentUser` changes it only for my user. I left it as it was.  
**Path:** `Get-Command *ExecutionPolicy*` → `Get-ExecutionPolicy` → `Get-ExecutionPolicy -List` → `Get-Help Set-ExecutionPolicy -Examples` (Example 4) → `Get-Help Set-ExecutionPolicy -Parameter Scope`

## Three of them in CMD

The full output is in [evidence/cmd-equivalents.txt](evidence/cmd-equivalents.txt).

| Question | CMD command | Help I read | What I could not find |
|---|---|---|---|
| Q1, stop a service | `net stop <service>` or `sc stop <service>` | `help` (it lists `sc` but not `net`) → `net help stop` (I knew `net` from the lab guide) → `sc stop /?` (failed) → `sc /?` | Anything like `-Force`. `net help stop` only warns that "Stopping one service can stop others", and `sc /?` has one line about `stop`. |
| Q2, folder and all subfolders | `dir /s` (I ran `dir /s /b`) | `help` → `dir /?` | An example. `dir /?` lists the switches but never shows a complete command. |
| Q3, hidden files | `dir /a:h` (I ran `dir /a:h %USERPROFILE%`) | `dir /?` | How to see hidden and normal files together, like with `-Force`. The help doesn't say what `/A` does without a letter after it. |

For Q1 I only read the help. I didn't stop a service from CMD.

## Which help was harder, and why

CMD was harder, because every program has its own way to ask for help. `dir /?` works, but `sc stop /?` thought `/?` was the name of a service and answered `[SC] OpenService FAILED 123`. The help I needed was one level up, in `sc /?`, and for `net` it is `net help stop`. In PowerShell I used the same `Get-Help <name> -Parameter <parameter>` for services, files, events and CSV. If I don't know the name of a command, `Get-Command *service*` finds it, but in CMD there is only the `help` list, and `net` isn't even in it. CMD help also doesn't tell you what a command returns, while `Get-Process | Get-Member` gave me all the memory properties for Q9. PowerShell had problems too: no examples for `Test-NetConnection` even after `Update-Help`, and a confusing type name in Q10. I'll give CMD one point: `dir /?` is about 40 lines, and `Get-Help Get-ChildItem -Examples` is about 400.

## What did not work the first time

- The VM opened Windows PowerShell 5.1 and the lab needs version 7. I installed it with `winget install --id Microsoft.PowerShell --source winget`.
- `sc stop /?` tried to open a service called `/?` and gave error 123. `sc /?` worked.
- The VM had the wrong time zone. I fixed it with `tzutil /s "Qyzylorda Standard Time"`, but the PowerShell window that was already open kept the old one. So 7:15 AM in `help-session.txt` is 20:15 in Almaty.

## AI use

Claude suggested which help commands to run for each question. It also drafted and edited this README from my logs, including the comparison paragraph. I ran all the commands myself in my VM, and the output behind every answer is in `evidence/`.

## Evidence

- [evidence/help-session.txt](evidence/help-session.txt): PowerShell transcript with every command and its output for Q1 to Q15
- [evidence/cmd-equivalents.txt](evidence/cmd-equivalents.txt): CMD help and output for Q1, Q2 and Q3
