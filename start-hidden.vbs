Set shell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")

projectDir = fso.GetParentFolderName(WScript.ScriptFullName)
logDir = projectDir & "\logs"

If Not fso.FolderExists(logDir) Then
    fso.CreateFolder(logDir)
End If

' 이미 실행 중인지 확인
portCheck = shell.Run("cmd /c netstat -ano | findstr "":3000 "" | findstr ""LISTENING"" >nul", 0, True)
If portCheck = 0 Then
    MsgBox "서버가 이미 실행 중입니다." & vbCrLf & "http://localhost:3000", vbInformation, "FitBite"
    WScript.Quit
End If

' 숨김 창으로 서버 실행 (Cursor 종료와 무관)
shell.Run "cmd /c cd /d """ & projectDir & """ && npm run dev >> """ & logDir & "\server.log"" 2>&1", 0, False

WScript.Sleep 3000

MsgBox "FitBite 서버가 백그라운드에서 시작되었습니다." & vbCrLf & vbCrLf & _
       "주소: http://localhost:3000" & vbCrLf & vbCrLf & _
       "로그: logs\server.log" & vbCrLf & _
       "종료: stop-server.bat", vbInformation, "FitBite"
