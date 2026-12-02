

# http://www.codeproject.com/Tips/827370/Custom-Message-Box-DLL

function return_response
{
  param(
    [object]$sender,
    [System.EventArgs]$eventargs
  )

  [string ]$button_text = ([System.Windows.Forms.Button]$sender[0]).Text

  if ($button_text -match '(Yes|No|OK|Cancel|Abort|Retry|Ignore)') {
    $script:Result = $button_text
  }
  $f.Dispose()
}

function add_buttons {
  param([psobject]$param)

  switch ($param) {
    ('None') {
      $button_ok.Width = 80
      $button_ok.Height = 24
      # $button_ok.Location = new-object System.Drawing.Point (391,114)
      $button_ok.Location = new-object System.Drawing.Point(361,84)
      $button_ok.Text = 'OK'
      $panel.Controls.Add($button_ok)
      $button_ok.add_click.Invoke({
          param(
            [object]$sender,
            [System.EventArgs]$eventargs
          )
          return_response ($sender,$eventargs)
        })

    }
    ('OK') {
      $button_ok.Width = 80
      $button_ok.Height = 24
      # $button_ok.Location = new-object System.Drawing.Point (391,114)
      $button_ok.Location = new-object System.Drawing.Point(361,84)
      $button_ok.Text = 'OK'
      $panel.Controls.Add($button_ok)
      $button_ok.add_click.Invoke({
          param(
            [object]$sender,
            [System.EventArgs]$eventargs
          )
          return_response ($sender,$eventargs)
        })
    }
    ('YesNo') {
      # add No button
      $button_no.Width = 80
      $button_no.Height = 24
      $button_no.Location = new-object System.Drawing.Point(361,84)
      $button_no.Text = 'No'
      $panel.Controls.Add($button_no)
      $button_no.add_click.Invoke({
          param(
            [object]$sender,
            [System.EventArgs]$eventargs
          )
          return_response ($sender,$eventargs)
        })
      # add Yes button
      $button_yes.Width = 80
      $button_yes.Height = 24
      $button_yes.Location = new-object System.Drawing.Point (($button_no.Location.X - $button_no.Width - 8), $button_no.Location.Y)
      $button_yes.Text = 'Yes'
      $panel.Controls.Add($button_yes)
      $button_yes.add_click.Invoke({
          param(
            [object]$sender,
            [System.EventArgs]$eventargs
          )
          return_response ($sender,$eventargs)
        })
    }
    ('YesNoCancel') {
      # add Cancel button
      $button_cancel.Width = 80
      $button_cancel.Height = 24
      # $button_cancel.Location = new-object System.Drawing.Point (391,114)
      $button_cancel.Location = new-object System.Drawing.Point(361,84)
      $button_cancel.Text = 'Cancel'
      $panel.Controls.Add($button_cancel)
      $button_cancel.add_click.Invoke({
          param(
            [object]$sender,
            [System.EventArgs]$eventargs
          )
          return_response ($sender,$eventargs)
        })
      # add No button
      $button_no.Width = 80
      $button_no.Height = 24
      $button_no.Location = new-object System.Drawing.Point (($button_cancel.Location.X - $button_cancel.Width - 8),$button_cancel.Location.Y)
      $button_no.Text = 'No'
      $panel.Controls.Add($button_no)
      $button_no.add_click.Invoke({
          param(
            [object]$sender,
            [System.EventArgs]$eventargs
          )
          return_response ($sender,$eventargs)
        })

      # add Yes button
      $button_yes.Width = 80
      $button_yes.Height = 24
      $button_yes.Location = new-object System.Drawing.Point (($button_no.Location.X - $button_no.Width - 8),$button_no.Location.Y)
      $button_yes.Text = 'Yes'
      $panel.Controls.Add($button_yes)
      $button_yes_Response.Invoke({
          param(
            [object]$sender,
            [System.EventArgs]$eventargs
          )
          return_response ($sender,$eventargs)
        })
    }
    ('RetryCancel') {
      # add Cancel button
      $button_cancel.Width = 80
      $button_cancel.Height = 24
      # $button_cancel.Location = new-object System.Drawing.Point (391,114)
      $button_cancel.Location = new-object System.Drawing.Point(361,84)
      $button_cancel.Text = 'Cancel'
      $panel.Controls.Add($button_cancel)
      $button_cancel.add_click.Invoke({
          param(
            [object]$sender,
            [System.EventArgs]$eventargs
          )
          return_response ($sender,$eventargs)
        })
      # add Retry button
      $button_retry.Width = 80
      $button_retry.Height = 24
      $button_retry.Location = new-object System.Drawing.Point (($button_cancel.Location.X - $button_cancel.Width - 8), $button_cancel.Location.Y)
      $button_retry.Text = 'Retry'
      $panel.Controls.Add($button_retry)
      $button_retry.add_click.Invoke({
          param(
            [object]$sender,
            [System.EventArgs]$eventargs
          )
          return_response ($sender,$eventargs)
        })

    }
    ('AbortRetryIgnore') {
      # add Ignore button
      $button_ignore.Width = 80
      $button_ignore.Height = 24
      #$button_ignore.Location = new-object System.Drawing.Point (391,114)
      $button_ignore.Location = new-object System.Drawing.Point(361,84)
      $button_ignore.Text = 'Ignore'
      $panel.Controls.Add($button_ignore)
      $button_ignore.add_click.Invoke({
          param(
            [object]$sender,
            [System.EventArgs]$eventargs
          )
          return_response ($sender,$eventargs)
        })
      # add Retry button
      $button_retry.Width = 80
      $button_retry.Height = 24
      $button_retry.Location = new-object System.Drawing.Point (($button_ignore.Location.X - $button_ignore.Width - 8), $button_ignore.Location.Y)
      $button_retry.Text = 'Retry'
      $panel.Controls.Add($button_retry)
      $button_retry.add_click.Invoke({
          param(
            [object]$sender,
            [System.EventArgs]$eventargs
          )
          return_response ($sender,$eventargs)
        })
      #add Abort button
      $button_abort.Width = 80
      $button_abort.Height = 24
      $button_abort.Location = new-object System.Drawing.Point (($button_retry.Location.X - $button_retry.Width - 8),$button_retry.Location.Y)
      $button_abort.Text = 'Abort'
      $panel.Controls.Add($button_abort)
      $button_abort.add_click.Invoke({
          param(
            [object]$sender,
            [System.EventArgs]$eventargs
          )
          return_response ($sender,$eventargs)
        })
    }
    default {}
  }
}

function add_icon_bitmap {
  param([psobject]$param)

  switch ($param)
  {
    ('Error') {
      $icon_bitmap.Image = ([System.Drawing.SystemIcons]::Error).ToBitmap()
    }
    ('Information') {
      $icon_bitmap.Image = ([System.Drawing.SystemIcons]::Information).ToBitmap()
    }
    ('Question') {
      $icon_bitmap.Image = ([System.Drawing.SystemIcons]::Question).ToBitmap()
    }
    ('Warning') {
      $icon_bitmap.Image = ([System.Drawing.SystemIcons]::Warning).ToBitmap()
    }
    default {
      $icon_bitmap.Image = ([System.Drawing.SystemIcons]::Information).ToBitmap()
    }
  }
}

function click_handler
{

  param(
    [object]$sender,
    [System.EventArgs]$eventArgs
  )
  if ($button_details.Tag.ToString() -match 'collapse')
  {
    $f.Height = $f.Height + $txtDescription.Height + 6
    $button_details.Tag = 'expand'
    $button_details.Text = 'Hide Details'
    $txtDescription.WordWrap = $true
    # txtDescription.Focus();
    # txtDescription.SelectionLength = 0;
  }
  elseif ($button_details.Tag.ToString() -match 'expand')
  {
    $f.Height = $f.Height - $txtDescription.Height - 6
    $button_details.Tag = 'collapse'
    $button_details.Text = 'Show Details'
  }
}

function set_message_text {
  param(
    [string]$messageText,
    [string]$Title,
    [string]$Description
  )
  $label_message.Text = $messageText
  if (($Description -ne $null) -and ($Description -ne ''))
  {
    $txtDescription.Text = $Description
    $txtDescription.Font = New-Object System.Drawing.Font(
    'Arial', 13,
    [System.Drawing.FontStyle]::Regular,
    [System.Drawing.GraphicsUnit]::Point
)
  }
  else
  {
    $button_details.Visible = $false
  }
  if (($Title -ne $null) -and ($Title -ne ''))
  {
    $f.Text = $Title
  }
  else
  {
    $f.Text = 'Your Message Box'
  }
}


function Show3
{
  param(
    [string]$messageText,
    [string]$messageTitle,
    [string]$description,
    [object]$IcOn,
    [object]$btn
  )

  $f = new-object System.Windows.Forms.Form
  $button_details = new-object System.Windows.Forms.Button
  $button_ok = new-object System.Windows.Forms.Button
  $button_yes = new-object System.Windows.Forms.Button
  $button_no = new-object System.Windows.Forms.Button
  $button_cancel = new-object System.Windows.Forms.Button
  $button_abort = new-object System.Windows.Forms.Button
  $button_retry = new-object System.Windows.Forms.Button
  $button_ignore = new-object System.Windows.Forms.Button
  $txtDescription = new-object System.Windows.Forms.TextBox
  $icon_bitmap = new-object System.Windows.Forms.PictureBox
  $panel = new-object System.Windows.Forms.Panel
  $label_message = new-object System.Windows.Forms.Label

  set_message_text $messageText $messageTitle $description
  add_icon_bitmap -param $IcOn
  add_buttons -param $btn
  $script:Result = 'Cancel'

  DrawBox
  [void]$f.ShowDialog()
  $f.Dispose()
  Write-Host ('$script:Result = ' + $script:Result)
  return $script:Result
}

function DrawBox
{
  $f.Controls.Add($panel)
  $panel.Dock = [System.Windows.Forms.DockStyle]::Fill
  # draw picturebox
  $icon_bitmap.Height = 36
  $icon_bitmap.Width = 40
  $icon_bitmap.Location = new-object System.Drawing.Point (10,11)
  $panel.Controls.Add($icon_bitmap)
  # add textbox
  $txtDescription.Multiline = $true
  $txtDescription.Height = 183
  $txtDescription.Width = 464
  $txtDescription.Location = new-object System.Drawing.Point (6,143)
  $txtDescription.BorderStyle = [System.Windows.Forms.BorderStyle]::Fixed3D
  $txtDescription.ScrollBars = [System.Windows.Forms.ScrollBars]::Both
  $txtDescription.ReadOnly = $true
  $panel.Controls.Add($txtDescription)

  # add detail button
  $button_details.Height = 24
  $button_details.Width = 96
  $button_details.Location = new-object System.Drawing.Point (6,84)
  $button_details.Tag = 'expand'
  $button_details.Text = 'Show Details'
  $panel.Controls.Add($button_details)
  $button_details.add_click.Invoke({
      param(
        [object]$sender,
        [System.EventArgs]$eventargs
      )
      click_handler ($sender,$eventargs)
    })

  $label_message.Location = new-object System.Drawing.Point (64,22)
  $label_message.AutoSize = $true
  $panel.Controls.Add($label_message)
  $f.Height = 360
  $f.Width = 483

  # set form layout
  $f.StartPosition = [System.Windows.Forms.FormStartPosition]::CenterScreen
  $f.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::FixedSingle
  $f.MaximizeBox = $false
  $f.MinimizeBox = $false
  ## frm.FormClosing += new FormClosingEventHandler(frm_FormClosing)
  $f.BackColor = [System.Drawing.SystemColors]::ButtonFace

  ## origin http://www.iconarchive.com/search?q=ico+files&page=7
  # change 
  # $f.Icon = new-object System.Drawing.Icon ([System.IO.Path]::Combine((Get-ScriptDirectory),"Martz90-Circle-Files.ico"))
  if ($button_details.Tag.ToString() -match 'expand')
  {
    $f.Height = $f.Height - $txtDescription.Height - 6
    $button_details.Tag = 'collapse'
    $button_details.Text = 'Show Details'
  }
}

# CUDA / NVIDIA hardware discovery diagnostic
# Recommended: Windows PowerShell ISE
# No administrator privileges should be required for the PnP query.
# Some registry entries may be inaccessible; these are skipped.

# NVIDIA / CUDA hardware discovery
# Windows PowerShell / PowerShell ISE

$vendorId = 'VEN_10DE'
$displayClass = '4d36e968-e325-11ce-bfc1-08002be10318'

# 1. PnP detection
$pnp = @(Get-PnpDevice -Class 'Display' -Status 'OK' -ErrorAction SilentlyContinue)

$nvidiaPnp = @(
    $pnp | Where-Object {
        $_.InstanceId -match $vendorId
    }
)

# 2. Display-class registry inventory
$registryPath = "HKLM:\SYSTEM\CurrentControlSet\Control\Class\{$displayClass}"

$driverInfo = @()
$registryScanCompleted = $false

try {
    $registryKeys = @(Get-ChildItem -Path $registryPath -ErrorAction Stop)

    $registryScanCompleted = $true

    foreach ($key in $registryKeys) {
        # Ignore non-numeric class subkeys
        if ($key.PSChildName -notmatch '^\d{4}$') {
            continue
        }

        try {
            $props = Get-ItemProperty -Path $key.PSPath -ErrorAction Stop

            $driverInfo += [PSCustomObject]@{
                RegistryKey      = $key.PSChildName
                DriverDesc       = $props.DriverDesc
                ProviderName     = $props.ProviderName
                MatchingDeviceId = $props.MatchingDeviceId
                IsNvidia         = [bool](
                    $props.MatchingDeviceId -match $vendorId
                )
            }
        }
        catch {
            # An inaccessible or malformed driver key
            # must not abort the complete inventory.
            continue
        }
    }
}
catch {
    Write-Warning "Cannot enumerate display-class registry keys: $_"
}

$nvidiaRegistry = @(
    $driverInfo | Where-Object { $_.IsNvidia }
)

# 3. Verdict: AND of independent detection checks
$checks = [ordered]@{
    PnpNvidiaDetected      = ($nvidiaPnp.Count -gt 0)
    RegistryNvidiaDetected = ($nvidiaRegistry.Count -gt 0)
}

$useGpu = (
    $checks.PnpNvidiaDetected -and
    $checks.RegistryNvidiaDetected
)

$verdict = if ($useGpu) {
    'Use GPU'
}
else {
    'Use CPU'
}

# 4. Diagnostic report
$report = New-Object System.Text.StringBuilder

[void]$report.AppendLine('CUDA hardware discovery')
[void]$report.AppendLine('=======================')
[void]$report.AppendLine('')

[void]$report.AppendLine('PnP devices:')
foreach ($device in $pnp) {
    [void]$report.AppendLine(
        ("  {0} [{1}]" -f $device.FriendlyName, $device.Status)
    )
}

[void]$report.AppendLine('')
[void]$report.AppendLine('NVIDIA PnP matches: {0}' -f $nvidiaPnp.Count)

foreach ($device in $nvidiaPnp) {
    [void]$report.AppendLine(
        ("  {0}" -f $device.InstanceId)
    )
}

[void]$report.AppendLine('')
[void]$report.AppendLine('Registry NVIDIA matches: {0}' -f $nvidiaRegistry.Count)

foreach ($driver in $nvidiaRegistry) {
    [void]$report.AppendLine(
        ("  {0}: {1} / {2}" -f
            $driver.RegistryKey,
            $driver.DriverDesc,
            $driver.ProviderName)
    )
}

[void]$report.AppendLine('')
[void]$report.AppendLine('Checks:')
foreach ($check in $checks.GetEnumerator()) {
    [void]$report.AppendLine(
        ("  {0}: {1}" -f $check.Key, $check.Value)
    )
}

[void]$report.AppendLine(
    "Registry scan completed: $registryScanCompleted"
)

[void]$report.AppendLine('')
[void]$report.AppendLine("VERDICT: $verdict")

# 5. Show3 presentation
Show3 `
    -messageText $verdict `
    -messageTitle 'CUDA hardware discovery' `
    -IcOn 'Information' `
    -btn 'OK' `
    -Description $report.ToString()
