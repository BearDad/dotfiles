-- env = XCURSOR_THEME,~/.local/share/icons/volantes_cursors/
-- env = XCURSOR_SIZE,12
-- env = GDK_BACKEND,wayland
-- env = QT_QPA_PLATFORM,wayland

hl.env("HYPRCURSOR_THEME", "Bibata-Original-Classic")
hl.env("HYPRCURSOR_SIZE", "16")
hl.env("XCURSOR_THEME", "Bibata-Original-Classic") -- fallback for GTK apps
hl.env("XCURSOR_SIZE", "16")

hl.env("GDK_BACKEND", "wayland")
hl.env("QT_QPA_PLATFORM", "wayland")

-- GTK >= 4.24 asks for blur through ext-background-effect-v1 and leaves it off
-- unless the app's CSS requests it, so Hyprland's decoration.blur never showed.
-- Without the protocol, GTK4 windows get the normal compositor blur.
hl.env("GDK_WAYLAND_DISABLE", "ext_background_effect_manager_v1")
