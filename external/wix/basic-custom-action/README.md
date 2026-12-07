
```

  * run in regular prompt (Windows 7) or elevated prompt  (Windows 10)

```cmd
msiexec.exe /l*v a.log /i Setup\bin\Debug\Setup.msi
```
observe the console window during the installer run

![capture  console window](screenshots/capture-paused-run-customaction.png)

You will need to type `exit` in the console - not close it.

observe in the MSI log (`a.log`):

```text
MSI (s) (C4!94) [13:48:01:410]: PROPERTY CHANGE: Adding TIME_ZONE property. Its value is 'Pacific Standard Time'.


Action ended 13:28:50: PublishProduct. Return value 1.
MSI (s) (74:28) [13:28:50:697]: Doing action: CA_GetTimeZone
MSI (s) (74:28) [13:28:50:697]: Note: 1: 2205 2:  3: ActionText 
Action start 13:28:50: CA_GetTimeZone.
MSI (s) (74:D8) [13:28:50:711]: Invoking remote custom action. DLL: C:\Windows\Installer\MSI78CB.tmp, Entrypoint: GetDateTime
MSI (s) (74:C4) [13:28:50:711]: Generating random cookie.
MSI (s) (74:C4) [13:28:50:711]: Created Custom Action Server with PID 3432 (0xD68).
MSI (s) (74:10) [13:28:50:741]: Running as a service.
MSI (s) (74:B0) [13:28:50:741]: Hello, I'm your 32bit Impersonated custom action server.
SFXCA: Failed to create temp directory. Error code 5
CustomAction CA_GetTimeZone returned actual error code 1603 (note this may not be 100% accurate if translation happened inside sandbox)

```
which is specified in
```xml
<CustomAction Id="CA_GetTimeZone" BinaryKey="CustomActionBinary" DllEntry="GetDateTime" Execute="immediate" Return="check"/>
```
and

```text
SI (s) (10:30) [13:42:32:243]: Doing action: CustomActionId
MSI (s) (10:30) [13:42:32:243]: Note: 1: 2205 2:  3: ActionText 
Action start 13:42:32: CustomActionId.
Action ended 13:42:32: CustomActionId. Return value 1.
MSI (s) (10:30) [13:42:32:243]: Doing action: DisplaySessionVariable
MSI (s) (10:30) [13:42:32:243]: Note: 1: 2205 2:  3: ActionText 
Action start 13:42:32: DisplaySessionVariable.
Action ended 13:42:32: DisplaySessionVariable. Return value 1.
```
defined in
```xml
<CustomAction Id="CustomActionId" BinaryKey="CustomActionBinary" DllEntry="MyCustomActionMethod" Execute="deferred" HideTarget="yes"/>
<CustomAction Id="DisplaySessionVariable" Directory="SystemFolder" ExeCommand="cmd /k echo START_TIME = &quot;[START_TIME]&quot;" Execute="deferred" Impersonate="no"/>

```
observe the text file created

```cmd
dir C:\temp\installed.txt

```
```text
    Directory: C:\temp


Mode                LastWriteTime         Length Name
----                -------------         ------ ----
-a----        2/29/2024   1:18 PM              0 installed.txt
```

confirm the event log message in `Application`:

![capture eventlog](screenshots/capture-eventlog.png)

```text
Written log file: c:\temp\installed.txt
```

* To write to Event Log, will need to create the source first. This requires the following command being call with elevated user rights:
```powershell
new-eventlog -source MyCustomEventSource1 -LogName Application
```
the cmdlet [creates](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/new-eventlog?view=powershell-5.1) a new classic event log and can also register an event source that writes to the new log or to an existing log


* To remove the custom log source run
```powershell
remove-eventlog -source MyCustomEventSource1
```

* To see the entries run

```powershell
get-eventlog -logname Application -source MyCustomEventSource1 -newest 2| format-list
```
this will print

```text
Index              : 91266
EntryType          : Information
InstanceId         : 701
Message            : The description for Event ID '701' in Source
                     'MyCustomEventSource' cannot be found.  The local
                     computer may not have the necessary registry information
                     or message DLL files to display the message, or you may
                     not have permission to access them.  The following
                     information is part of the event:'Written log file:
                     c:\temp\installed.txt'
Category           : (1)
CategoryNumber     : 1
ReplacementStrings : {Written log file: c:\temp\installed.txt}
Source             : MyCustomEventSource
TimeGenerated      : 4/12/2023 8:51:30 AM
TimeWritten        : 4/12/2023 8:51:30 AM
UserName           :
```

Alternatively use an existing event source e.g. `MsiInstaller` or `EventSystem`

### Uninstall
```powershell
msiexec.exe /l*v a.log /qn /x bin\Debug\Setup.msi
```
confirm the prompt to uninstall the product
### Note

`sc.exe` has a new option:
```cmd
sc showsid TrustedInstaller
``` 
```text
NAME: TrustedInstaller. 
SERVICE SID: S-1-5-80-956008885-3418522649-1831038044-1853292631-2271478464. 
STATUS: Inactive
```
 the actual `sid` will be unique to the machine

### See Also 

  * Creating and referencing a C# custom action __Wix Cookbook__ [book extract](https://resources.oreilly.com/examples/9781784393212/-/tree/master/chapter_6/code/recipe_1/customactioninstaller/CustomActionInstaller)
  * [WIX custom action to prompt user to close applications during install / unintall](https://www.codeproject.com/Articles/584105/Prompt-user-to-close-applications-on-install-unins)
  * long discussion about ask to [use WiX Toolset on Linux](https://github.com/wixtoolset/issues/issues/4381) 
  * [linux equivalent of WIX Installer](https://stackoverflow.com/questions/13290035/linux-equivalent-of-wix-installer-needed) - links to some answers are dead
  * [use Wine to build MSI](https://stackoverflow.com/questions/10240484/build-msi-in-wine)
  * [list of available WIX alternatives for Linux](https://alternativeto.net/software/wix/?platform=linux)(NOTE: none of the applications actually tried)
  * about [run the WiX tools on Linux using Wine and Mono](https://wiki.gnome.org/Projects/GTK/Win32/WiX)
  * [Windows Installer Error Messages (for Developers)](https://bit.ly/msi-error-codes)
  * [Debug system error codes](https://bit.ly/windows-error-codes)
  * [COM Error Codes](https://bit.ly/com-error-codes)
  * [Enable Windows Installer logging](https://support.microsoft.com/kb/223300) - explains the flags in the value `KEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows\Installer\Logging`
  * [Windows Installer Microsoft Documentation](https://bit.ly/msidocs)
  * [wine](https://github.com/wine-mirror/wine/tree/master/dlls/msi)
  * [Wix Toolset Sample project with skeleton custom actions](https://github.com/Chanyong-Park/wixtoolsetsample)
  * [Docker Image hosting Wix Toolset on Wine and Debian slim i386](https://github.com/utilitywarehouse/docker-wixtoolset)
   * [powershell commands](https://github.com/icuxika/WiXToolset3Builder) to generate MSI from `.wixobj` using basic Wix build console tools without invoking `msbuild.exe`
   * [kenhys/wixtoolset-examples](https://github.com/kenhys/wixtoolset-examples)
   * [use Group Policy to remotely install software](https://learn.microsoft.com/en-us/troubleshoot/windows-server/group-policy/use-group-policy-to-install-software)
   * [deploy Software using Group Policy](https://activedirectorypro.com/deploy-software-using-group-policy)
   * __lessmsi__ [project page](https://lessmsi.activescott.com/) and [source repository](https://github.com/activescott/lessmsi)
   * [history](https://en.wikipedia.org/wiki/Windows_Installer)


### Author
[Serguei Kouzmine](kouzmine_serguei@yahoo.com)
