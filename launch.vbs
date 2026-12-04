Option Explicit
' Silent launcher: starts the tool through Task Scheduler (highest privileges),
' so Windows Explorer / SmartScreen is not involved.
Dim fso, sh, dir, rc
Set fso = CreateObject("Scripting.FileSystemObject")
Set sh = CreateObject("WScript.Shell")
dir = fso.GetParentFolderName(WScript.ScriptFullName)

rc = sh.Run("schtasks /query /tn PetitPlanetFPSUnlocker", 0, True)
If rc <> 0 Then
    sh.Run "powershell -NoProfile -ExecutionPolicy Bypass -File """ & dir & "\install-task.ps1""", 0, True
End If

sh.Run "schtasks /run /tn PetitPlanetFPSUnlocker", 0, False
