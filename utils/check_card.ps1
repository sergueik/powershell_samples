$pnp = get-pnpdevice -class "Display" -Status "OK" -erroraction SilentlyContinue |select-object InstanceId,FriendlyName
$pnp  | format-list
<#
InstanceId   : PCI\VEN_8086&DEV_9A49&SUBSYS_380217AA&REV_01\3&11583659&1&10
FriendlyName : Intel(R) Iris(R) Xe Graphics
#>
($pnp | where-object { $_.instanceid -match 'VEN_10DE' } ).Count
<#
0
#>
get-childitem -path 'HKLM:\SYSTEM\CurrentControlSet\Control\Class' | where-object { $_.name  -match'{4d36e968-e325-11ce-bfc1-08002be10318' } | select-object name | format-list
# NOTE: still gets wrapped in console !
<#
Name : HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}
#>
       
get-childitem -path 'HKLM:\SYSTEM\CurrentControlSet\Control\Class' | where-object { $_.name  -match '{4d36e968-e325-11ce-bfc1-08002be10318' } | select-object -expandproperty Property | format-list

get-childitem -path 'HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}' -erroraction SilentlyContinue 

# NOTE: get-childitem : Requested registry access is not allowed.
# the display will cut after showing DriverStorePathForComputeRuntime 

<# NOTE:
get-childitem -path 'HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}' -name 'pschildname' -erroraction SilentlyContinue
will still fail with:
get-childitem : Cannot call method. The provider does not support the use of filters
#>
$drivers =  get-childitem -path 'HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}' -erroraction SilentlyContinue |where-object { $_.pschildname -match '\d{4}$' }  
$drivers | foreach-object { $name = $_.PsChildname ;  $props =  get-itemproperty  -erroraction SilentlyContinue -path $_.PSPath ;  $props | select-object -property DriverDesc,ProviderName,MatchingDeviceId | where-object { $_.DriverDesc -ne $null } | format-list| write-output; <# the registry key name is not informative #>  ($props | where-object { $_.MatchingDeviceId -match 'VEN_10DE' } ).Count
} 
# TODO: combine using PSCustomObject
 
