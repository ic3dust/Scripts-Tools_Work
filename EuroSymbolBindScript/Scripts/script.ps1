$ahk = "https://www.autohotkey.com/download/ahk-v2.exe"
$local = "$env:TEMP\AutoHotkey_v2.0_setup.exe"

try {
    Invoke-WebRequest -Uri $ahk -OutFile $local -UseBasicParsing
} catch {
    Exit 1
}
$target = "$env:LOCALAPPDATA\Programs\AutoHotkey"
$args = "/silent /installto `"$target`""
$proc = Start-Process -FilePath $local -ArgumentList $args -PassThru -NoNewWindow
$ended = $proc.WaitForExit(60 * 1000)

if (-not $ended){
	Stop-Process -Id $proc.Id -Force
	Exit 1
	}
Remove-Item -Path $local -Force

# SCRIPT CREATION + MOVING IT TO STARTUP DIR

$p = "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Startup"
$s = '<!5::SendText(' + [char]0x22 + [char]0x20AC + [char]0x22 + ')'
$d = "$p\euro.ahk"

if  (Test-Path -Path $d){
	Set-Content -Path $d -Value $s -Force -Encoding utf8
	}else{
		New-Item -Path $d -ItemType File -Value $s | Out-Null
	}
	
# RUN SCRIPT + SHOW SUCCESS MESSAGE IN WINDOW

Invoke-Item -Path $d
Add-Type -AssemblyName System.Windows.Forms
[System.Windows.Forms.MessageBox]::Show("Alt + 5 is now a hotkey for EUR symbol, test it! (AHK version: v2.0)", "Done!") 