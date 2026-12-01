-- Hyprland >= 0.55 (Lua config). Start Fcitx5 with the session.
hl.on("hyprland.start", function()
    hl.exec_cmd("fcitx5 -d")
end)
