' Runs zoxide add without showing a console window (invoked from Explorer context menu).
If WScript.Arguments.Count < 1 Then WScript.Quit 1
Dim sh, exe, p
Set sh = CreateObject("Wscript.Shell")
exe = "__ZOXIDE_EXE__"
p = WScript.Arguments(0)
If Len(p) = 0 Then WScript.Quit 1
sh.Run Chr(34) & exe & Chr(34) & " add " & Chr(34) & p & Chr(34), 0, False
Set sh = Nothing
