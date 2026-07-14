$p = "$env:LOCALAPPDATA\Programs\AutoHotkey\UX\AutoHotkeyUX.exe"
Add-Type -AssemblyName System.Windows.Forms

Get-Process -Name "AutoHotkey*" -ErrorAction SilentlyContinue | Stop-Process -Force

if (Test-Path $p){
	$arg = """$env:LOCALAPPDATA\Programs\AutoHotkey\UX\install.ahk"" /uninstall /silent"
	
	try{
		$proc = Start-Process -FilePath $p -ArgumentList $arg -PassThru -NoNewWindow -ErrorAction Stop
		$ended = $proc.WaitForExit(30 * 1000)
		if (-not $ended){
			Stop-Process -Id $proc.Id -Force
			[System.Windows.Forms.MessageBox]::Show("Not uninstalled! Timed out.", "Error")
			Exit 1			
		}else{
			Start-Sleep 2
			$sp = "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Startup"
			$fp = "$env:LOCALAPPDATA\Programs\AutoHotkey"
			$rp1 = "HKCU:\Software\AutoHotkey"
			$rp2 = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\AutoHotkey"

			if (Test-Path $sp){
				Get-ChildItem -Path $sp -Filter "*.ahk" -Recurse | Remove-Item -Force -Verbose
			}
			if (Test-Path $fp){
				Remove-Item -Path $fp -Recurse -Force -ErrorAction SilentlyContinue
			}
			if (Test-Path $rp1){
				Remove-Item -Path $rp1 -Recurse -Force -ErrorAction SilentlyContinue
			}
			if (Test-Path $rp2){
				Remove-Item -Path $rp2 -Recurse -Force -ErrorAction SilentlyContinue
			}

			#Remove-Item -Path "$env:USERPROFILE\Documents\*.ahk" -Force -ErrorAction SilentlyContinue
			[System.Windows.Forms.MessageBox]::Show("AutoHotkey and startup scripts were successfully deleted!", "Done!") 
		}
	}
	catch{
		[System.Windows.Forms.MessageBox]::Show("Failed to run uninstaller. $($_.Exception.Message)", "Error") 
	}
} else{
	[System.Windows.Forms.MessageBox]::Show("AutoHotkey was not found", "Error") 

} 


