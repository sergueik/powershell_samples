### Info

[CUDA](https://en.wikipedia.org/wiki/CUDA) (originally an acronym for **Compute Unified Device Architecture**) is NVIDIA's parallel computing platform and programming model that allows software to use compatible GPUs ([Graphics Processing Units](https://en.wikipedia.org/wiki/Graphics_processing_unit)) for general-purpose computation, through direct access to GPU resources and efficient workload distribution.

It enables applications to offload suitable workloads to the GPU, accelerating parallel computation. CUDA is widely used in scientific computing and particularly in [Machine Learning](https://en.wikipedia.org/wiki/Machine_learning) and [Artificial Neural Networks](https://en.wikipedia.org/wiki/Neural_network_(machine_learning)).

The acronym is now generally used as a proper name for the platform rather than interpreted literally as an API specification.

On Windows, hardware enumeration is handled transparently by **Plug and Play** [PnP](https://en.wikipedia.org/wiki/Plug_and_play), which discovers devices at boot time and when hardware changes, maintaining device configuration information in the registry.

Strictly speaking, identifying a GPU through PnP is not the same as establishing CUDA compatibility. PnP detection alone at setup time is insufficient. However, when the expected diversity of hardware is low, as in an enterprise environment, one can reasonably trust the adapter identification to correspond to an NVIDIA GPU with a CUDA-capable architecture.

| Evidence | Confidence | Action |
|---|---|---|
| Exact PnP match | High | Use detected hardware |
| Known enterprise configuration match | High for identification | Cross-check PnP |
| Closest model match | Tentative | Record and investigate |
| No reliable match | Unknown | Conservative CPU fallback |

```code
flowchart TB
%% Detect GPU using Windows-PNP<br/>Registry Lookup
BEGIN(((Installer)))
END(("🧠<br/>RUN<br/>MODEL"))
Application[["Application installer"]]
CLEANER1[/"machine.json"/]
CLEANER2[/"/etc/machine.json"/]
REGISTRY([REGISTRY:<br/>PNP])
DRIVER[["🖥<b/>DRIVER"]]
PS[["Power shell Script"]]
Choose{Cuda<br/>Capable?}
Hypervisor[Hypervisor]
GPU[["🚀GPU"]]
CPU[["🚁CPU"]]

BEGIN --> PS
PS -..- REGISTRY -.- DRIVER

PS --"Driver details" --> CLEANER1
CLEANER1-.-Hypervisor
Hypervisor --"copyto"--> CLEANER2
CLEANER2  -- "Driver details" --> Application
Hypervisor--"guestcontrol<br/>run<br/>command"--> Application
Application--Configure runner -->Choose
Choose --yes-->GPU
Choose --no-->CPU
CPU --> END
GPU --> END



```
![Flow](screenshots/capture-flow.png)
```mermaid
flowchart TB
%% Detect GPU using Windows-PNP<br/>Registry Lookup
BEGIN(((Installer)))
END(("🧠<br/>RUN<br/>MODEL"))
Application[["Application installer"]]
CLEANER1[/"machine.json"/]
CLEANER2[/"/etc/machine.json"/]
REGISTRY([REGISTRY:<br/>PNP])
DRIVER[["🖥<b/>DRIVER"]]
PS[["Power shell Script"]]
Choose{Cuda<br/>Capable?}
Hypervisor[Hypervisor]
GPU[["🚀GPU"]]
CPU[["🚁CPU"]]

BEGIN --> PS
PS -..- REGISTRY -.- DRIVER

PS --"Driver details" --> CLEANER1
CLEANER1-.-Hypervisor
Hypervisor --"copyto"--> CLEANER2
CLEANER2  -- "Driver details" --> Application
Hypervisor--"guestcontrol<br/>run<br/>command"--> Application
Application--Configure runner -->Choose
Choose --yes-->GPU
Choose --no-->CPU
CPU --> END
GPU --> END


```
![Capture Powershell ISE](screenshots/capture-verdict.png)


#### Deciphering the Key 

```mermaid
packet
    title PCI Configuration Header (offset 0x00)
    0-15: "Vendor ID (16 bits)"
    16-31: "Device ID (16 bits)"
```
```code
PCI\VEN_8086&DEV_9A49&SUBSYS_380217AA&REV_01
```

The fields mean:

|Field|Meaning|Portion in the Example above|
|-----|-------|----------------------------|
|`PCI`|Enumerator / bus type|`PCI`|
|`VEN`|PCI vendor identifier|`8086`|
|`DEV`|Vendor-assigned device identifier|`9A49`|
|`SUBSYS`|Subsystem identifiers|`380217AA`|
|`REV`|Hardware revision|`01`|

### Background Note


### Hardware discovery: identification versus capability

Hardware discovery has a familiar spectrum of solutions, ranging from trivial identification to fairly sophisticated capability probing.

Consider CPU feature detection. Sometimes knowing the vendor is sufficient (Intel, AMD, or even a virtualized CPU exposed by VirtualBox). Other scenarios require inspecting CPUID feature flags, processor family and model. The most demanding approach is actually attempting to execute the instruction whose availability is in question.

These approaches answer different questions and have different costs. Not every consumer of hardware discovery needs to understand or use the most sophisticated detection machinery. Often, a simple vendor or model identification completely answers the practical question.

GPU/CUDA detection follows the same principle: use the simplest sufficiently reliable evidence for the deployment environment, and reserve deeper probing for ambiguous cases.

an enterprise product, installed on relatively predictable enterprise hardware, fails at the point where hardware discovery should arguably be easiest. The customers then become an informal compatibility-testing department

Hardware discovery should reduce installation decisions, not transfer them to the customer. When GPU capability cannot be established reliably, a predictable CPU fallback is preferable to a failed installation.


copying an installer error into Copilot, blindly applying the proposed fix, and rerunning the installer is becoming a recognizable form of operational hotfixing. It can occasionally work, but it also conceals the original defect and makes the next installation harder to diagnose.

### The enterprise laptop as a managed appliance

ThinkPad is not a recent invention. IBM introduced the brand in 1992, and Lenovo acquired IBM's Personal Computing Division, including ThinkPad, in 2005.

An interesting observation from our hardware-detection experiments is that several bank-supplied ThinkPads appear to share nearly identical hardware configurations and firmware policies, with Intel integrated graphics consistently preferred.

In retrospect, this is entirely logical.

A bank purchasing laptops is not selecting machines primarily for gaming performance or maximum graphics throughput. It is procuring a qualified computing platform with predictable security properties, reliability, serviceability, driver support and lifecycle management.

The procurement checklist is likely to favor:

- A limited and validated hardware configuration matrix.
- Integrated graphics and predictable driver dependencies.
- Controlled firmware and BIOS configuration.
- Restricted boot and peripheral options.
- Hardware encryption and enterprise security controls.
- Consistent power-management and recovery behavior.
- Reduced opportunities for unauthorized configuration changes.

The resulting laptop is closer to a managed computing appliance than a consumer PC.

Its ability to run demanding games was probably never an acceptance criterion.

That observation also explains why a CUDA-detection installer must not assume that every modern Windows laptop contains an NVIDIA GPU. The absence of CUDA hardware can be an intentional and perfectly reasonable enterprise design decision.


### A historical note: The Registry, Plug and Play, and Apple

The Windows Registry was not invented specifically for Plug and Play. Its predecessor appeared in Windows 3.1 (1992), initially serving OLE registration, drag-and-drop, and file associations. Windows 95 and Windows NT subsequently expanded it into a centralized hierarchical configuration database, including hardware and driver configuration.

An interesting example of architectural reuse followed: the Registry, originally developed for a different purpose, proved remarkably suitable as a repository for Plug and Play configuration and device information.

Apple had pursued automatic hardware discovery through its Macintosh Slot Manager and NuBus expansion architecture. Later, with PCI-based Power Macintosh systems, Apple adopted Open Firmware (IEEE 1275), which constructed a hardware Device Tree during firmware initialization. This provided a more firmware-oriented, hierarchical description of the machine and its peripherals.

The two approaches illustrate different engineering philosophies:

- **Windows:** a central operating-system-managed configuration database, integrated with Plug and Play and driver management.
- **Apple Power Macintosh:** firmware-assisted hardware discovery, device-tree construction, and driver identification.

Both approaches addressed the same fundamental problem: hardware should identify itself, the operating system should understand what is installed, and users should not have to manually configure every expansion device.

Our use of `Get-PnpDevice` and the Windows Registry is a small modern example of this historical infrastructure still doing useful work.