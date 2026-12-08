### Info

this directory contains installer of a set of cross invoking Powershell scripts which are invoked during the product install in one or two ways offered by Wix Toolset
for the side effect (e.g. in this examle some information logged to Windows Event Log or custom Scheduled Task is created

based on [chapter_1 Wix Code example](https://resources.oreilly.com/examples/9781784393212/-/blob/master/chapter_1/code/recipe_2/consoleapplicationinstaller/ConsoleApplicationInstaller/Product.wxs) from the book __WiX 3.6: A Developer's Guide to Windows Installer XML__ published by Packt and misc. stackoverflow posts listed at the end.
### Usage

```powershell
$env:PATH="${env:PATH};C:\Windows\Microsoft.NET\Framework\v4.0.30319"
msbuild.exe Setup.wixproj
```

* Check that the log is present:
```powershell
wevtutil.exe enum-logs | findstr.exe -i mycustomlog2
```

* Get Log information


```powershell
wevtutil.exe get-log mycustomlog2
```
```text
name: mycustomlog2
enabled: true
type: Admin
owningPublisher:
isolation: Application
channelAccess: O:BAG:SYD:(A;;0xf0007;;;SY)(A;;0x7;;;BA)(A;;0x7;;;SO)(A;;0x3;;;IU)(A;;0x3;;;SU)(A;;0x3;;;S-1-5-3)(A;;0x3;;;S-1-5-33)(A;;0x1;;;S-1-5-32-573)
logging:
  logFileName: %SystemRoot%\System32\Winevt\Logs\mycustomlog2.evtx
  retention: false
  autoBackup: false
  maxSize: 1052672
publishing:
  fileMax: 1


```

* Clear log entries

```powersshell
wevtutil.exe clear-log  mycustomlog2
```

NOTE: `wevtutil.exe` supports abbreviated immemorable aliases like `el`, `gl`, `cl` etc.

#### Install

* in elevated prompt

```cmd
msiexec.exe /l*v a.log /qn /i bin\Debug\Setup.msi
```
the Event Log warning
```text
The machine-default permission settings do not grant Local Activation permission for the COM Server application with CLSID 
{C2F03A33-21F5-47FA-B4BB-156362A2F239}
 and APPID 
{316CDED5-E4AE-4B15-9113-7055D84DCC97}
 to the user DESKTOP-0SV1A61\sergueik SID (S-1-5-21-3028441426-3809254866-3147432692-1001) 
 from address LocalHost (Using LRPC) running in the application container 
 Microsoft.Windows.ShellExperienceHost_10.0.19041.1320_neutral_neutral_cw5n1h2txyewy 
 SID (S-1-15-2-155514346-2573954481-755741238-1654018636-1233331829-3075935687-2861478708). 
 This security permission can be modified using the Component Services administrative tool.
```
check the progress in MSI log:
```sh
iconv -f UTF-16 -t UTF-8 a.log  | grep launcher.ps1
```
```text
MSI (s) (40:0C) [09:48:28:060]: Executing op: ComponentRegister(ComponentId={33B93B79-A971-406F-AC6D-FE5FA2F602CD},KeyPath=C:\Program Files\Powershell Script Runner\launcher.ps1,State=3,,Disk=1,SharedDllRefCount=0,BinaryType=0)
MSI (s) (40:0C) [09:48:28:060]: Executing op: FileCopy(SourceName=launcher.ps1,SourceCabKey=launcherScript,DestName=launcher.ps1,Attributes=512,FileSize=809,PerTick=65536,,VerifyMedia=1,,,,,CheckCRC=0,,,InstallMode=58982400,HashOptions=0,HashPart1=140920389,HashPart2=-1951568243,HashPart3=2111282475,HashPart4=-502840771,,)
MSI (s) (40:0C) [09:48:28:060]: File: C:\Program Files\Powershell Script Runner\launcher.ps1;   To be installed;        Won't patch;    No existing file
MSI (s) (40:0C) [09:48:28:099]: PROPERTY CHANGE: Adding WixQuietExecCmdLine property. Its value is '"C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe" -noprofile -noninteractive -file "C:\Program Files\Powershell Script Runner\launcher.ps1" "mycustomlog2" "message {287fa6ac-42ba-47b9-b6a2-affedad7b2f7} text" 2'.
MSI (s) (40!14) [09:48:28:122]: PROPERTY CHANGE: Deleting WixQuietExecCmdLine property. Its current value is '"C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe" -noprofile -noninteractive -file "C:\Program Files\Powershell Script Runner\launcher.ps1" "mycustomlog2" "message {287fa6ac-42ba-47b9-b6a2-affedad7b2f7} text" 2'.
WixQuietExec:  File C:\Program Files\Powershell Script Runner\launcher.ps1 cannot be loaded

```
After confirming the fule is present in the dir "C:\Program Files\Powershell Script Runner\launcher.ps1"
```
 Volume in drive C has no label.
 Volume Serial Number is 96FB-094F

 Directory of C:\Program Files\Powershell Script Runner

03/19/2024  06:43 AM               809 launcher.ps1
               1 File(s)            809 bytes
               0 Dir(s)   1,601,851,392 bytes free
```
try to run it:
```cmd
C:\Users\sergueik>powershell -file "C:\Program Files\Powershell Script Runner\launcher.ps1"
```
```text
File C:\Program Files\Powershell Script Runner\launcher.ps1 cannot be loaded
because running scripts is disabled on this system. For more information, see
about_Execution_Policies at https:/go.microsoft.com/fwlink/?LinkID=135170.
    + CategoryInfo          : SecurityError: (:) [], ParentContainsErrorRecord
   Exception
    + FullyQualifiedErrorId : UnauthorizedAccess

```
update `script execution policies`:

```powershell
set-executionpolicy unrestricted
```
```text
Execution Policy Change
The execution policy helps protect you from scripts that you do not trust.
Changing the execution policy might expose you to the security risks described
in the about_Execution_Policies help topic at
https:/go.microsoft.com/fwlink/?LinkID=135170. Do you want to change the
execution policy?
[Y] Yes  [A] Yes to All  [N] No  [L] No to All  [S] Suspend  [?] Help
(default is "N"):Yes
```
uninstall and install the application. Check the installer log:
```sh
iconv -f UTF-16 -t UTF-8 a.log  | grep launcher.ps1
```
```text
MSI (s) (54:0C) [10:26:52:626]: Executing op: ComponentRegister(ComponentId={33B93B79-A971-406F-AC6D-FE5FA2F602CD},KeyPath=C:\Program Files\Powershell Script Runner\launcher.ps1,State=3,,Disk=1,SharedDllRefCount=0,BinaryType=0)
MSI (s) (54:0C) [10:26:52:626]: Executing op: FileCopy(SourceName=launcher.ps1,SourceCabKey=launcherScript,DestName=launcher.ps1,Attributes=512,FileSize=809,PerTick=65536,,VerifyMedia=1,,,,,CheckCRC=0,,,InstallMode=58982400,HashOptions=0,HashPart1=140920389,HashPart2=-1951568243,HashPart3=2111282475,HashPart4=-502840771,,)
MSI (s) (54:0C) [10:26:52:626]: File: C:\Program Files\Powershell Script Runner\launcher.ps1;   To be installed;        Won't patch;    No existing file
MSI (s) (54:0C) [10:26:52:666]: PROPERTY CHANGE: Adding WixQuietExecCmdLine property. Its value is '"C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe" -noprofile -noninteractive -file "C:\Program Files\Powershell Script Runner\launcher.ps1" "mycustomlog2" "message {287fa6ac-42ba-47b9-b6a2-affedad7b2f7} text" 2'.
Action start 10:26:52: SetWixQuietExecCmdLine.
MSI (s) (54:0C) [10:26:52:668]: Doing action: InvokePowershell
MSI (s) (54:0C) [10:26:52:668]: Note: 1: 2205 2:  3: ActionText 
Action ended 10:26:52: SetWixQuietExecCmdLine. Return value 1.
MSI (s) (54:C4) [10:26:52:668]: Invoking remote custom action. DLL: C:\Windows\Installer\MSI70E1.tmp, Entrypoint: WixQuietExec
MSI (s) (54:70) [10:26:52:668]: Generating random cookie.
MSI (s) (54:70) [10:26:52:671]: Created Custom Action Server with PID 3580 (0xDFC).
MSI (s) (54:80) [10:26:52:687]: Running as a service.
MSI (s) (54:2C) [10:26:52:687]: Hello, I'm your 32bit Impersonated custom action server.
MSI (s) (54!30) [10:26:52:687]: PROPERTY CHANGE: Deleting WixQuietExecCmdLine property. Its current value is '"C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe" -noprofile -noninteractive -file "C:\Program Files\Powershell Script Runner\launcher.ps1" "mycustomlog2" "message {287fa6ac-42ba-47b9-b6a2-affedad7b2f7} text" 2'.
Action start 10:26:52: InvokePowershell.
WixQuietExec:  POWERSHELL SCRIPT RUN: script_path: C:\Program Files\Powershell Script Runner
WixQuietExec:  write-eventlog : The source name "mycustomlog2" does not exist on computer 
WixQuietExec:  "localhost".
WixQuietExec:  At C:\Program Files\Powershell Script Runner\dependency.ps1:7 char:1
WixQuietExec:  + write-eventlog -logname $logname -source $source -eventid $eventid  - ...
WixQuietExec:  + ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
WixQuietExec:      + CategoryInfo          : InvalidOperation: (:) , InvalidO 
WixQuietExec:     perationException
WixQuietExec:      + FullyQualifiedErrorId : Microsoft.PowerShell.Commands.WriteEventLogComma 
WixQuietExec:     nd
WixQuietExec:   
Action ended 10:26:53: InvokePowershell. Return value 1.
Action ended 10:26:53: INSTALL. Return value 1.
MSI (s) (54!30) [10:26:52:687]: PROPERTY CHANGE: Deleting WixQuietExecCmdLine property. Its current value is '"C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe" -noprofile -noninteractive -file "C:\Program Files\Powershell Script Runner\launcher.ps1" "mycustomlog2" "message {287fa6ac-42ba-47b9-b6a2-affedad7b2f7} text" 2'.


```

try to run script interactively again:
```cmd
powershell -file "C:\Program Files\Powershell Script Runner\launcher.ps1" mycustomlog2 test
```
```text
POWERSHELL SCRIPT RUN: script_path: C:\Program Files\Powershell Script Runner
write-eventlog : The source was not found, but some or all event logs could not be searched.  Inaccessible logs: Security, State.
At C:\Program Files\Powershell Script Runner\dependency.ps1:7 char:1
+ write-eventlog -logname $logname -source $source -eventid $eventid  - ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : NotSpecified: (:) [Write-EventLog], SecurityException
    + FullyQualifiedErrorId : System.Security.SecurityException,Microsoft.PowerShell.Commands.WriteEventLogCommand

```
```powershell
get-eventlog -logname mycustomlog2
```

```text

   Index Time          EntryType   Source                 InstanceID Message
   ----- ----          ---------   ------                 ---------- -------
       3 Dec 07 10:36  Information MyCustomEventSource2            0 Test lo...
```

provide explicit log source argument and rerun

```
MSI (s) (2C:7C) [10:48:19:540]: Executing op: ComponentRegister(ComponentId={33B93B79-A971-406F-AC6D-FE5FA2F602CD},KeyPath=C:\Program Files\Powershell Script Runner\launcher.ps1,State=3,,Disk=1,SharedDllRefCount=0,BinaryType=0)
MSI (s) (2C:7C) [10:48:19:571]: Executing op: FileCopy(SourceName=launcher.ps1,SourceCabKey=launcherScript,DestName=launcher.ps1,Attributes=512,FileSize=883,PerTick=65536,,VerifyMedia=1,,,,,CheckCRC=0,,,InstallMode=58982400,HashOptions=0,HashPart1=-1356309244,HashPart2=-2008818280,HashPart3=-1938373652,HashPart4=1735336193,,)
MSI (s) (2C:7C) [10:48:19:571]: File: C:\Program Files\Powershell Script Runner\launcher.ps1;   To be installed;        Won't patch;    No existing file
MSI (s) (2C:7C) [10:48:19:604]: PROPERTY CHANGE: Adding WixQuietExecCmdLine property. Its value is '"C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe" -noprofile -noninteractive -file "C:\Program Files\Powershell Script Runner\launcher.ps1" "mycustomlog2" "message {287fa6ac-42ba-47b9-b6a2-affedad7b2f7} text" "MyCustomEventSource2" 2'.

Action start 10:48:19: InvokePowershell.
WixQuietExec:  At C:\Program Files\Powershell Script Runner\launcher.ps1:4 char:41
WixQuietExec:  +   $source = $null
WixQuietExec:  +                                         ~
WixQuietExec:  Missing ')' in function parameter list.
WixQuietExec:  At C:\Program Files\Powershell Script Runner\launcher.ps1:6 char:1
WixQuietExec:  + )
WixQuietExec:  + ~
WixQuietExec:  Unexpected token ')' in expression or statement.
WixQuietExec:      + CategoryInfo          : ParserError: (:) , ParentContainsErrorRecordEx 
WixQuietExec:     ception
WixQuietExec:      + FullyQualifiedErrorId : MissingEndParenthesisInFunctionParameterList
WixQuietExec:   
WixQuietExec:  Error 0x80070001: Command line returned an error.
WixQuietExec:  Error 0x80070001: QuietExec Failed
WixQuietExec:  Error 0x80070001: Failed in ExecCommon method
CustomAction InvokePowershell returned actual error code 1603 (note this may not be 100% accurate if translation happened inside sandbox)
Action ended 10:48:19: InvokePowershell. Return value 3.
Action ended 10:48:19: INSTALL. Return value 3.


MSI (s) (2C!EC) [10:48:19:623]: PROPERTY CHANGE: Deleting WixQuietExecCmdLine property. Its current value is '"C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe" -noprofile -noninteractive -file "C:\Program Files\Powershell Script Runner\launcher.ps1" "mycustomlog2" "message {287fa6ac-42ba-47b9-b6a2-affedad7b2f7} text" "MyCustomEventSource2" 2'.
WixQuietExec:  At C:\Program Files\Powershell Script Runner\launcher.ps1:4 char:41
WixQuietExec:  At C:\Program Files\Powershell Script Runner\launcher.ps1:6 char:1

```

fix the typo, confirm the success message in msi.log:

```text
MSI (s) (2C:00) [10:53:54:643]: Verifying accessibility of file: launcher.ps1
MSI (s) (2C:00) [10:53:54:693]: PROPERTY CHANGE: Adding WixQuietExecCmdLine property. Its value is '"C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe" -noprofile -noninteractive -file "C:\Program Files\Powershell Script Runner\launcher.ps1" "mycustomlog2" "message {287fa6ac-42ba-47b9-b6a2-affedad7b2f7} text" "MyCustomEventSource2" 2'.
MSI (s) (2C!0C) [10:53:54:723]: PROPERTY CHANGE: Deleting WixQuietExecCmdLine property. Its current value is '"C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe" -noprofile -noninteractive -file "C:\Program Files\Powershell Script Runner\launcher.ps1" "mycustomlog2" "message {287fa6ac-42ba-47b9-b6a2-affedad7b2f7} text" "MyCustomEventSource2" 2'.
MSI (s) (2C:00) [10:53:55:131]: Windows Installer installed the product. Product Name: Powershell Script Runner Installer. Product Version: 1.0.0.0. Product Language: 1033. Manufacturer: My Company. Installation success or error status: 0.
```
and presence of the log message:


![capture event log](screenshots/capture-eventlog-message.png)

```powershell
get-eventlog -logname mycustomlog2|select-object -first 1|format-list

```

```text
Index              : 4
EntryType          : Information
InstanceId         : 2
Message            : MESSAGE {287FA6AC-42BA-47B9-B6A2-AFFEDAD7B2F7} TEXT
Category           : %1
CategoryNumber     : 1
ReplacementStrings : {MESSAGE {287FA6AC-42BA-47B9-B6A2-AFFEDAD7B2F7} TEXT}
Source             : MyCustomEventSource2
TimeGenerated      : 12/7/2026 10:53:55 AM
TimeWritten        : 12/7/2026 10:53:55 AM
UserName           :
```
#### Successful Install

After the succesful install, check the messages added to the eventlog:
```poweshell
get-eventlog -logname mycustomlog2
```
```text

   Index Time          EntryType   Source                 InstanceID Message
   ----- ----          ---------   ------                 ---------- -------
   13586 Mar 23 10:10  Information mycustomlog2                         2 MESSAGE...
```
```poweshell
get-eventlog -logname mycustomlog2|format-list
```

```text

Index              : 13586
EntryType          : Information
InstanceId         : 2
Message            : MESSAGE {287FA6AC-42BA-47B9-B6A2-AFFEDAD7B2F7} TEXT
Category           : (1)
CategoryNumber     : 1
ReplacementStrings : {MESSAGE {287FA6AC-42BA-47B9-B6A2-AFFEDAD7B2F7} TEXT}
Source             : mycustomlog2
TimeGenerated      : 3/23/2024 11:10:37 AM
TimeWritten        : 3/23/2024 11:10:37 AM
UserName           :

```
this eventlog entry is produced by running the powershell script `launcher.ps1` during the install (see the `//SetProperty[@Id="WixQuietExecCmdLine"]/@Value`attribute):
```text
POWERSHELLEXE]&quot; -noprofile -noninteractive -file &quot;[#launcherScript]&quot; &quot;mycustomlog2&quot; &quot;message [MESSAGEID] text&quot; 2```
```powershell
"C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe" -noprofile -noninteractive -file "C:\Program Files\Powershell Script Runner\launcher.ps1" "mycustomlog2" "message {287FA6AC-42BA-47B9-B6A2-AFFEDAD7B2F7} text" 2
```
eventually calling system cmdlet
```powershell
write-eventlog -logname mycustomlog2 -source mycustomlog2 -eventid 1 -entrytype  information -message 'message from the script'
```
one can examine the contents of MSI:

![capture event log](screenshots/capture-lessmsi.png)

The scripts will be installed to `c:\Program Files\Powershell Script Runner`

```powershell
dir 'c:\Program Files\Powershell Script Runner'
```
```text
 Directory of c:\Program Files\Powershell Script Runner

03/08/2024  07:20 AM    <DIR>          .
03/08/2024  07:20 AM    <DIR>          ..
03/08/2024  04:32 AM               196 dependency.ps1
03/08/2024  06:47 AM               215 launcher.ps1
               2 File(s)            411 bytes
```
and removed during uninstall
#### Error Troubleshooting

* examine `a.log` against errors like below and troubleshoot:

```text
MSI (s) (50:5C) [15:05:06:362]: Hello, I'm your 32bit Impersonated custom action server.
WixQuietExec:  Error 0x80070057: Failed to get command line data
WixQuietExec:  Error 0x80070057: Failed to get Command Line
WixQuietExec:  Error 0x80070057: Failed in ExecCommon method
CustomAction InvokeTestPS1 returned actual error code 1603 (note this may not be 100% accurate if translation happened inside sandbox)
Action ended 15:05:06: InvokeTestPS1. Return value 3.
MSI (s) (50:BC) [15:05:06:377]: Machine policy value 'DisableRollback' is 0

```
```text
MSI (s) (44:20) [04:40:46:051]: Hello, I'm your 32bit Impersonated custom action server.
MSI (s) (44!28) [04:40:46:067]: PROPERTY CHANGE: Deleting WixQuietExecCmdLine property. Its current value is '"C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe" -noprofile -noninteractive -file "C:\Users\sergueik\AppData\Local\Powershell Script Runner Installer\launcher.ps1" "mycustomlog2" "message text"'.
WixQuietExec:  The argument 'C:\Users\sergueik\AppData\Local\Powershell Script Runner Installer\launcher.ps1' to the -File parameter does not exist. Provide the path to an existing '.ps1' file as an argument to the -File parameter.
WixQuietExec:  Windows PowerShell 
WixQuietExec:  Copyright (C) 2016 Microsoft Corporation. All rights reserved.
WixQuietExec:  
WixQuietExec:  Error 0xfffd0000: Command line returned an error.
WixQuietExec:  Error 0xfffd0000: QuietExec Failed
WixQuietExec:  Error 0xfffd0000: Failed in ExecCommon method
CustomAction InvokeTestPS1 returned actual error code 1603 (note this may not be 100% accurate if translation happened inside sandbox)

```

```text
MSI (s) (08:A8) [06:11:01:630]: PROPERTY CHANGE: Adding WixQuietExecCmdLine property. Its value is 'cmd /k echo "C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe" -noprofile -noninteractive -file "C:\Program Files\Powershell Script Runner\launcher.ps1" "mycustomlog2" "message text"'.
WixQuietExec:  Command string must begin with quoted application name.
WixQuietExec:  Error 0x80070057: invalid command line property value
WixQuietExec:  Error 0x80070057: Failed to get Command Line
WixQuietExec:  Error 0x80070057: Failed in ExecCommon method
CustomAction InvokeTestPS1 returned actual error code 1603 (note this may not be 100% accurate if translation happened inside sandbox)
```

```text
MSI (s) (08:44) [06:17:17:357]: Invoking remote custom action. DLL: C:\Windows\Installer\MSI2111.tmp, Entrypoint: WixQuietExec
MSI (s) (08:C8) [06:17:17:357]: Generating random cookie.
MSI (s) (08:C8) [06:17:17:388]: Created Custom Action Server with PID 2544 (0x9F0).
MSI (s) (08:5C) [06:17:17:481]: Running as a service.
MSI (s) (08:5C) [06:17:17:481]: Hello, I'm your 32bit Impersonated custom action server.
MSI (s) (08!58) [06:17:17:496]: PROPERTY CHANGE: Deleting WixQuietExecCmdLine property. Its current value is '"C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe" -noprofile -noninteractive -file "C:\Program Files\Powershell Script Runner\launcher.ps1" "mycustomlog2" "message text"'.
WixQuietExec:  The argument 'C:\Program Files\Powershell Script Runner\launcher.ps1' to the -File parameter does not exist. Provide the path to an existing '.ps1' file as an argument to the -File parameter.
WixQuietExec:  Windows PowerShell 
WixQuietExec:  Copyright (C) 2016 Microsoft Corporation. All rights reserved.
WixQuietExec:  
WixQuietExec:  Error 0xfffd0000: Command line returned an error.
WixQuietExec:  Error 0xfffd0000: QuietExec Failed
WixQuietExec:  Error 0xfffd0000: Failed in ExecCommon method
CustomAction InvokeTestPS1 returned actual error code 1603 (note this may not be 100% accurate if translation happened inside sandbox)

```
```text
MSI (s) (B8:A0) [08:29:03:201]: Hello, I'm your 32bit Impersonated custom action server.
MSI (s) (B8!3C) [08:29:03:201]: PROPERTY CHANGE: Deleting WixQuietExecCmdLine property. Its current value is '"C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe" -noprofile -noninteractive -file "C:\Program Files\Powershell Script Runner\launcher.ps1" "mycustomlog2" "message text"'.
WixQuietExec:  . : The term '.\dependency.ps1' is not recognized as the name of a cmdlet, 
WixQuietExec:  function, script file, or operable program. Check the spelling of the name, or 
WixQuietExec:  if a path was included, verify that the path is correct and try again.
WixQuietExec:  At C:\Program Files\Powershell Script Runner\launcher.ps1:8 char:3
WixQuietExec:  + . .\dependency.ps1 -message $message -logname $logname
WixQuietExec:  +   ~~~~~~~~~~~~~~~~
WixQuietExec:      + CategoryInfo          : ObjectNotFound: (.\dependency.ps1:String) , Co 
WixQuietExec:     mmandNotFoundException
WixQuietExec:      + FullyQualifiedErrorId : CommandNotFoundException
WixQuietExec:   
Action ended 8:29:03: InvokeTestPS1. Return value 1.
Action ended 8:29:03: INSTALL. Return value 1.
Property(S): UpgradeCode = {0105D0B1-94A7-456F-8D01-C8767596625B}
Property(S): POWERSHELLEXE = C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe
Property(S): INSTALLFOLDER = C:\Program Files\Powershell Script Runner\
Property(S): ProgramFilesFolder = C:\Program Files\
Property(S): TARGETDIR = C:\

```

```text
MSI (s) (B8:08) [08:35:41:604]: Hello, I'm your 32bit Impersonated custom action server.
MSI (s) (B8!74) [08:35:41:604]: PROPERTY CHANGE: Deleting WixQuietExecCmdLine property. Its current value is '"C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe" -noprofile -noninteractive -file "C:\Program Files\Powershell Script Runner\launcher.ps1" "mycustomlog2" "message text"'.
WixQuietExec:  . : The term 'C:\Windows\system32\dependency.ps1' is not recognized as the 
WixQuietExec:  name of a cmdlet, function, script file, or operable program. Check the 
WixQuietExec:  spelling of the name, or if a path was included, verify that the path is 
WixQuietExec:  correct and try again.
WixQuietExec:  At C:\Program Files\Powershell Script Runner\launcher.ps1:9 char:3
WixQuietExec:  + . ((resolve-path -path '.').path + '\' + 'dependency.ps1') -message $ ...
WixQuietExec:  +   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
WixQuietExec:      + CategoryInfo          : ObjectNotFound: (C:\Windows\system32\dependency. 
WixQuietExec:     ps1:String) , CommandNotFoundException
WixQuietExec:      + FullyQualifiedErrorId : CommandNotFoundException
WixQuietExec:   
Action ended 8:35:41: InvokeTestPS1. Return value 1.
Action ended 8:35:41: INSTALL. Return value 1.
Property(S): UpgradeCode = {0105D0B1-94A7-456F-8D01-C8767596625B}

```

```text
WixQuietExec:  . : The term 'C:\Program Files\Powershell Script 
WixQuietExec:  Runner\launcher.ps1\dependency.ps1' is not recognized as the name of a cmdlet, 
WixQuietExec:  function, script file, or operable program. Check the spelling of the name, or 
WixQuietExec:  if a path was included, verify that the path is correct and try again.
WixQuietExec:  At C:\Program Files\Powershell Script Runner\launcher.ps1:10 char:3
WixQuietExec:  + . ($script_path + '\' + 'dependency.ps1') -message $message -logname  ...
WixQuietExec:  +   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
WixQuietExec:      + CategoryInfo          : ObjectNotFound: (C:\Program File...\dependency.p 
WixQuietExec:     s1:String) , CommandNotFoundException
WixQuietExec:      + FullyQualifiedErrorId : CommandNotFoundException

```
```text

MSI (s) (E0:AC) [13:06:52:271]: Hello, I'm your 32bit Impersonated custom action server.
MSI (s) (E0!54) [13:06:52:271]: PROPERTY CHANGE: Deleting WixQuietExecCmdLine property. Its current value is '"C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe" -noprofile -noninteractive -file "C:\Program Files\Powershell Script Runner\launcher.ps1" "mycustomlog2" "message text"'.
Action start 13:06:52: InvokeTestPS1.
WixQuietExec:  C:\Program Files\Powershell Script Runner\launcher.ps1 : Cannot bind 
WixQuietExec:  positional parameters because no names were given.
WixQuietExec:      + CategoryInfo          : InvalidArgument: (:) , ParentConta 
WixQuietExec:     insErrorRecordException
WixQuietExec:      + FullyQualifiedErrorId : AmbiguousPositionalParameterNoName,launcher.ps1
WixQuietExec:   
WixQuietExec:  Error 0x80070001: Command line returned an error.
WixQuietExec:  Error 0x80070001: QuietExec Failed
WixQuietExec:  Error 0x80070001: Failed in ExecCommon method
CustomAction InvokeTestPS1 returned actual error code 1603 (note this may not be 100% accurate if translation happened inside sandbox)

```
### Cleanup

```powershell
msiexec.exe /l*v a.log /qn /x bin\Debug\Setup.msi
```
### Background

#### Installed script — File table

Script installed on disk:

- Script is included as an ordinary MSI file.
- Windows Installer installs it into the target directory.
- Custom action invokes it using its installed path.
- It remains on disk as part of the installed product

#### Embedded script — Binary table

Script packaged inside MSI

- Script is stored as a Binary table stream.
- It is not installed as an ordinary product file.
- The custom action references the embedded resource.
- For native VBScript/JScript, Windows Installer can execute it directly.
- For PowerShell, an additional extraction or execution mechanism is necessary.

#### External script — Loose file

Script outside MSI

- Script is not packaged in the MSI.
- It is already available at an external location, or supplied separately.
- Custom action invokes it using its external path.
- The MSI does not control its installation or removal.


Windows Installer natively support VBScript/JScript custom-action types, but PowerShell scripts require a PowerShell host (powershell.exe).
this adds two more alternative categories :

#### VBScript, Binary table	Native MSI script custom action
#### VBScript, installed file	Native script from installed file


### Notes

Official 32-bit Git for Windows installers have been discontinued after version [2.48.1]() - 
32-bit Installer (Legacy) is available on [releases page]().
during the install it warns

```text
Git for Windows (32-bit) is nearing its end of support.
More information at https://gitforwindows.org/32-bit.html
```
There is also an
Minimal 32-bit Build named [MinGit](https://github.com/evansendra/mingit) which is Maintained but lacks Bash.

__WiX 3.x__ is also retired and available in archived repo [wixtoolset/wix3](https://github.com/wixtoolset/wix3/releases/tag/wix3141rtm) 
```sh
curl -skLo ~/Downloads/wix314.exe https://github.com/wixtoolset/wix3/releases/download/wix3141rtm/wix314.exe
```

```sh
sc.exe stop wuauserv
sc.exe config wuauserv start=disabled
sc.exe queryex wuauserv
pushd C:\Windows\SoftwareDistribution
del /s/q *.*
popd
```


### See Also

  * https://wixtoolset.org/docs/tools/wixext/quietexec/
  * https://stackoverflow.com/questions/6044069/how-to-execute-wix-custom-action-after-installation
  * https://github.com/wixtoolset/issues/issues/1265
  * https://wixtoolset.org/docs/tools/wixexe/   
  * https://stackoverflow.com/questions/27499072/split-a-folder-path-and-file-name
   * https://wixtoolset.org/docs/v3/customactions/shellexec/
   * https://wixtoolset.org/docs/v3/customactions/qtexec/
   * https://wixtoolset.org/docs/tools/wixext/quietexec/
   * https://stackoverflow.com/questions/31305483/switches-in-wixshellexectarget
  * [history](https://en.wikipedia.org/wiki/Windows_Installer)

### Author
[Serguei Kouzmine](kouzmine_serguei@yahoo.com)
