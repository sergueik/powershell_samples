param(
  [string] $logname = 'mycustomlog2',
  [int] $eventid = 1,
  [string] $source = 'mycustomlog2',
  [string] $message
)
write-eventlog -logname $logname -source $source -eventid $eventid  -entrytype  information -message $message
