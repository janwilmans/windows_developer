done:

- windows menu to the right lower corner
- remove 'Show more options'
- remove copilot (windows_11_remove_copilot.ps1 + windows_11_hmi_dev_disable_ai.reg)
- disable recall (windows_11_hmi_dev_disable_ai.reg)
- disable edge, kept installed (windows_11_hmi_dev_disable_edge.reg)
- show all tray icons
  + not in the .reg files: EnableAutoTray is ignored since Windows 11 22H2,
    which stores a per-icon IsPromoted flag under
    HKCU\Control Panel\NotifyIconSettings\<id> with machine-specific ids.
    Needs a script that sets IsPromoted=1 on every subkey, re-run for new apps.
- never suspend while charging (windows_11_hmi_dev_ui_tweaks.reg)
- do nothing on lid close when plugged in (windows_11_hmi_dev_ui_tweaks.reg)
- disable 'send diagnostics' / telemetry (windows_11_hmi_dev_disable_telemetry.reg)

todo:
- remove spy features
- install brave
- disable or uninstall onedrive
