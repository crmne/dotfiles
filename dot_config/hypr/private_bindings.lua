-- Personal bindings loaded after Omarchy's defaults.

-- Reserve this shortcut for Todoist, clearing any inherited binding first.
hl.unbind("SUPER + SHIFT + T")
o.bind("SUPER + SHIFT + T", "Todoist", {
	webapp = "https://app.todoist.com/app",
	focus = true,
})
o.bind("SUPER + SHIFT + I", "Activity", { tui = "btop" })

-- Replace Google Photos with Immich.
hl.unbind("SUPER + SHIFT + P")
o.bind("SUPER + SHIFT + P", "Immich", {
	webapp = "https://photos.paolino.me",
	focus = true,
})

-- NuPhy keyboards (Halo75 V2 with QMK keymap crmne, Air75 V3 remapped with
-- nuphyctl) send the same codes from their top row. Brightness,
-- media, volume and Print Screen use Omarchy's default bindings.

-- Mission Control key (QMK KC_MISSION_CONTROL, NuPhy 0x7E06).
o.bind("XF86LaunchA", "Omarchy menu", "omarchy-menu toggle")
o.bind("SHIFT + XF86LaunchA", "Apps menu", "omarchy-menu toggle apps")

-- Search key (QMK KC_WWW_SEARCH), and Ctrl+Alt+Super+Space on any keyboard.
o.bind("XF86Search", "Find files", "omarchy-shell shell toggle crmne.files")

-- Microphone key: dictation by default, mute with Shift.
hl.unbind("SUPER + CTRL + X")
hl.unbind("XF86AudioMicMute")
hl.unbind("SHIFT + XF86AudioMicMute")
o.bind("XF86AudioMicMute", "Toggle dictation", "omarchy-dictation toggle")
o.bind("SHIFT + XF86AudioMicMute", "Mute microphone", "omarchy-audio-input-mute", { locked = true })

-- Moon key (QMK MAC_DND, NuPhy 0x7E16): notifications, night light with Shift.
o.bind_toggle("XF86DoNotDisturb", "Toggle silencing notifications", "notification-silencing")
o.bind("SHIFT + XF86DoNotDisturb", "Toggle night light", "omarchy-toggle-nightlight")

-- AI assistants, most used on the easiest chord. Chat with Work's app keeps
-- one copy (Tauri single-instance over D-Bus): launching it again shows the
-- running window. The web apps focus their open window instead of a new one.
o.rebind("SUPER + SHIFT + A", "Chat with Work", { launch = "cww-app" })
o.rebind("SUPER + SHIFT + ALT + A", "Claude", { webapp = "https://claude.ai", focus = true })
o.rebind("SUPER + SHIFT + CTRL + A", "Grok", { webapp = "https://grok.com", focus = true })
o.rebind("SUPER + SHIFT + CTRL + ALT + A", "Gemini", { webapp = "https://gemini.google.com/app", focus = true })
o.rebind("SUPER + ALT + A", "ChatGPT", { webapp = "https://chatgpt.com", focus = true })

-- Replace Omarchy's Spotify launcher with Spotifast. A plain launch is
-- enough: a second copy asks the running one to show its window and exits.
hl.unbind("SUPER + SHIFT + M")
o.bind("SUPER + SHIFT + M", "Spotifast", { launch = "spotifast" })

-- Replace Omarchy's WhatsApp launcher with ZapFast. A plain launch is
-- enough: a second copy asks the running one to show its window and exits.
hl.unbind("SUPER + SHIFT + G")
o.bind("SUPER + SHIFT + G", "ZapFast", { launch = "zapfast" })

hl.unbind("SUPER + SHIFT + ALT + G")
o.bind("SUPER + SHIFT + ALT + G", "Signal", { omarchy = "signal" })

-- Files opening shortcut (managed from Files settings).
dofile(os.getenv("HOME") .. "/.config/hypr/crmne-files.lua")
