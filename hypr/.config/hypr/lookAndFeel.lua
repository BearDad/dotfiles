-- ── Snappy workflow ────────────────────────────────────────────────

hl.config({
	general = {
		gaps_in = 0,
		gaps_out = 0,
		border_size = 1,
		layout = "dwindle",
	},
	-- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
	dwindle = {
		preserve_split = true, -- You probably want this
	},
	decoration = {
		rounding = 0,
		-- Default is size 8, 1 pass. GTK4 apps also need GDK_WAYLAND_DISABLE (env.lua)
		blur = {
			enabled = true,
			size = 8,
			passes = 3,
		},
		-- Shadow has no per-window depth control (only the no_shadow on/off
		-- toggle), so this range is global — but with gaps_in/out = 0 it's
		-- only ever visible around floating windows (AI scratchpads, file
		-- pickers, etc.), never between tiled ones. Default range is 4.
		shadow = {
			range = 18,
		},
	},
})

-- Ref https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- "Smart gaps" / "No gaps when only"
-- uncomment all if you wish to use that.
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({
--     name  = "no-gaps-wtv1",
--     match = { float = false, workspace = "w[tv1]" },
--     border_size = 0,
--     rounding    = 0,
-- })
-- hl.window_rule({
--     name  = "no-gaps-f1",
--     match = { float = false, workspace = "f[1]" },
--     border_size = 0,
--     rounding    = 0,
-- })

--
-- -- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ for more
-- hl.config({
-- 	master = {
-- 		new_status = "master",
-- 	},
-- })
--
-- -- See https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/ for more
-- hl.config({
-- 	scrolling = {
-- 		fullscreen_on_one_column = true,
-- 	},
-- })
