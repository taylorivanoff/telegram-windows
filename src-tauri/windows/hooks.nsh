; Startup + telegram-windows:// protocol

!macro NSIS_HOOK_POSTINSTALL
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Telegram Web" '"$INSTDIR\Telegram Web.exe"'
  WriteRegStr HKCU "Software\Classes\telegram-windows" "" "URL:Telegram Web"
  WriteRegStr HKCU "Software\Classes\telegram-windows" "URL Protocol" ""
  WriteRegStr HKCU "Software\Classes\telegram-windows\shell\open\command" "" '"$INSTDIR\Telegram Web.exe" "%1"'
!macroend

!macro NSIS_HOOK_PREUNINSTALL
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Telegram Web"
  DeleteRegKey HKCU "Software\Classes\telegram-windows"
!macroend
