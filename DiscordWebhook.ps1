Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# hide the powershell console window
Add-Type @"
using System;
using System.Runtime.InteropServices;
public class Win32 {
    [DllImport("kernel32.dll")]
    public static extern IntPtr GetConsoleWindow();
    [DllImport("user32.dll")]
    public static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);
}
"@
$hwnd = [Win32]::GetConsoleWindow()
[Win32]::ShowWindow($hwnd,0)

$form = New-Object System.Windows.Forms.Form
$form.Text = "Discord Webhook Sender"
$form.Size = New-Object System.Drawing.Size(420, 600)
$form.StartPosition = "CenterScreen"
$form.MaximizeBox = $false

# tooltip helper
$tooltip = New-Object System.Windows.Forms.ToolTip
$tooltip.AutoPopDelay = 5000
$tooltip.InitialDelay = 500
$tooltip.ReshowDelay = 200
$tooltip.ShowAlways = $true

$labelUrl = New-Object System.Windows.Forms.Label
$labelUrl.Text = "Webhook URL:"
$labelUrl.Location = New-Object System.Drawing.Point(10, 10)
$labelUrl.Size = New-Object System.Drawing.Size(100, 20)
$form.Controls.Add($labelUrl)

$textUrl = New-Object System.Windows.Forms.TextBox
$textUrl.Location = New-Object System.Drawing.Point(10, 30)
$textUrl.Size = New-Object System.Drawing.Size(390, 20)
$form.Controls.Add($textUrl)
$tooltip.SetToolTip($textUrl, "Paste the full Discord webhook URL here.")

# username override
$labelUsername = New-Object System.Windows.Forms.Label
$labelUsername.Text = "Username (optional):"
$labelUsername.Location = New-Object System.Drawing.Point(10, 60)
$labelUsername.Size = New-Object System.Drawing.Size(120, 20)
$form.Controls.Add($labelUsername)

$textUsername = New-Object System.Windows.Forms.TextBox
$textUsername.Location = New-Object System.Drawing.Point(10, 80)
$textUsername.Size = New-Object System.Drawing.Size(390, 20)
$form.Controls.Add($textUsername)
$tooltip.SetToolTip($textUsername, "Optional: override the username shown on the webhook message.")

# avatar URL override
$labelAvatar = New-Object System.Windows.Forms.Label
$labelAvatar.Text = "Avatar URL (optional):"
$labelAvatar.Location = New-Object System.Drawing.Point(10, 110)
$labelAvatar.Size = New-Object System.Drawing.Size(130, 20)
$form.Controls.Add($labelAvatar)

$textAvatar = New-Object System.Windows.Forms.TextBox
$textAvatar.Location = New-Object System.Drawing.Point(10, 130)
$textAvatar.Size = New-Object System.Drawing.Size(390, 20)
$form.Controls.Add($textAvatar)
$tooltip.SetToolTip($textAvatar, "Optional: URL of an image to use as the avatar.")

$labelMsg = New-Object System.Windows.Forms.Label
$labelMsg.Text = "Message:"
$labelMsg.Location = New-Object System.Drawing.Point(10, 160)
$labelMsg.Size = New-Object System.Drawing.Size(100, 20)
$form.Controls.Add($labelMsg)

$textMsg = New-Object System.Windows.Forms.TextBox
$textMsg.Location = New-Object System.Drawing.Point(10, 180)
$textMsg.Size = New-Object System.Drawing.Size(390, 120)
$textMsg.Multiline = $true
$form.Controls.Add($textMsg)
$tooltip.SetToolTip($textMsg, "The content of the message to send.")

# embed title
$labelEmbedTitle = New-Object System.Windows.Forms.Label
$labelEmbedTitle.Text = "Embed Title (optional):"
$labelEmbedTitle.Location = New-Object System.Drawing.Point(10, 310)
$labelEmbedTitle.Size = New-Object System.Drawing.Size(130, 20)
$form.Controls.Add($labelEmbedTitle)

$textEmbedTitle = New-Object System.Windows.Forms.TextBox
$textEmbedTitle.Location = New-Object System.Drawing.Point(10, 330)
$textEmbedTitle.Size = New-Object System.Drawing.Size(390, 20)
$form.Controls.Add($textEmbedTitle)
$tooltip.SetToolTip($textEmbedTitle, "Optional: title text for an embed.")

# embed description
$labelEmbedDesc = New-Object System.Windows.Forms.Label
$labelEmbedDesc.Text = "Embed Description (optional):"
$labelEmbedDesc.Location = New-Object System.Drawing.Point(10, 360)
$labelEmbedDesc.Size = New-Object System.Drawing.Size(160, 20)
$form.Controls.Add($labelEmbedDesc)

$textEmbedDesc = New-Object System.Windows.Forms.TextBox
$textEmbedDesc.Location = New-Object System.Drawing.Point(10, 380)
$textEmbedDesc.Size = New-Object System.Drawing.Size(390, 60)
$textEmbedDesc.Multiline = $true
$form.Controls.Add($textEmbedDesc)
$tooltip.SetToolTip($textEmbedDesc, "Optional: description for the embed.")

# embed color (hex)
$labelEmbedColor = New-Object System.Windows.Forms.Label
$labelEmbedColor.Text = "Embed Color (hex):"
$labelEmbedColor.Location = New-Object System.Drawing.Point(10, 460)
$labelEmbedColor.Size = New-Object System.Drawing.Size(120, 20)
$form.Controls.Add($labelEmbedColor)

$textEmbedColor = New-Object System.Windows.Forms.TextBox
$textEmbedColor.Location = New-Object System.Drawing.Point(140, 460)
$textEmbedColor.Size = New-Object System.Drawing.Size(120, 20)
$form.Controls.Add($textEmbedColor)
$tooltip.SetToolTip($textEmbedColor, "Hex colour (e.g. #ff0000) for the embed.")

# file attachment
$labelFile = New-Object System.Windows.Forms.Label
$labelFile.Text = "Attachment (optional):"
$labelFile.Location = New-Object System.Drawing.Point(10, 490)
$labelFile.Size = New-Object System.Drawing.Size(120, 20)
$form.Controls.Add($labelFile)

$textFile = New-Object System.Windows.Forms.TextBox
$textFile.Location = New-Object System.Drawing.Point(140, 490)
$textFile.Size = New-Object System.Drawing.Size(240, 20)
$form.Controls.Add($textFile)
$tooltip.SetToolTip($textFile, "Path to a file to attach to the webhook.")

$buttonBrowse = New-Object System.Windows.Forms.Button
$buttonBrowse.Text = "Browse..."
$buttonBrowse.Location = New-Object System.Drawing.Point(390, 488)
$buttonBrowse.Size = New-Object System.Drawing.Size(60, 24)
$buttonBrowse.Add_Click({
    $ofd = New-Object System.Windows.Forms.OpenFileDialog
    if ($ofd.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) {
        $textFile.Text = $ofd.FileName
    }
})
$form.Controls.Add($buttonBrowse)

$button = New-Object System.Windows.Forms.Button
$button.Text = "Send"
$button.Location = New-Object System.Drawing.Point(165, 530)
$button.Size = New-Object System.Drawing.Size(80, 30)
$button.Add_Click({
    $body = @{}
    if ($textMsg.Text) { $body.content = $textMsg.Text }
    if ($textUsername.Text) { $body.username = $textUsername.Text }
    if ($textAvatar.Text) { $body.avatar_url = $textAvatar.Text }

    if ($textEmbedTitle.Text -or $textEmbedDesc.Text -or $textEmbedColor.Text) {
        $embed = @{}
        if ($textEmbedTitle.Text) { $embed.title = $textEmbedTitle.Text }
        if ($textEmbedDesc.Text) { $embed.description = $textEmbedDesc.Text }
        if ($textEmbedColor.Text) {
            # convert hex to decimal colour
            try {
                $embed.color = [int]::Parse($textEmbedColor.Text.TrimStart('#'), 'AllowHexSpecifier')
            } catch {}
        }
        $body.embeds = @($embed)
    }

    $json = $body | ConvertTo-Json -Depth 4
    try {
        if ($textFile.Text -and (Test-Path $textFile.Text)) {
            # send as multipart with file
            $formData = @{ payload_json = $json; file = Get-Item $textFile.Text }
            Invoke-RestMethod -Uri $textUrl.Text -Method Post -Form $formData
        } else {
            Invoke-RestMethod -Uri $textUrl.Text -Method Post -ContentType "application/json" -Body $json
        }
        [System.Windows.Forms.MessageBox]::Show("Message sent!")
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Failed to send: $_")
    }
})
$form.Controls.Add($button)

# small version/credits note
$labelVersion = New-Object System.Windows.Forms.Label
$labelVersion.Text = "v1.0 - by OpfinderA"
$labelVersion.Location = New-Object System.Drawing.Point(10, 560)
$labelVersion.Size = New-Object System.Drawing.Size(200, 20)
$form.Controls.Add($labelVersion)

$form.ShowDialog()