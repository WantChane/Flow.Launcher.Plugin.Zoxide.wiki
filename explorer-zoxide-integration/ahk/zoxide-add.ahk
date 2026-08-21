#Requires AutoHotkey v2.0
if A_Args.Length < 1
	ExitApp 1
RunWait '"__ZOXIDE_EXE__" add "' A_Args[1] '"', A_ScriptDir, "Hide"
ExitApp 0
