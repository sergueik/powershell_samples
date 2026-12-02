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


