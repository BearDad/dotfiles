-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
-- Rules match by model (desc: prefix of `hyprctl monitors all` description),
-- so they follow the monitor regardless of the port it's plugged into.

-- Laptop panel
hl.monitor({
	output = "desc:BOE 0x0C29",
	mode = "1920x1080@144.0",
	position = "auto",
	scale = 1.5,
})

-- AOC Q27G2SG4 (1440p; 144 Hz max over HDMI, 170 Hz over DP)
hl.monitor({
	output = "desc:AOC Q27G2SG4",
	mode = "2560x1440@143.91",
	position = "0x0",
	scale = 1.6,
})

-- Any other monitor (e.g. the 1080p 165 Hz one): highest refresh rate
hl.monitor({
	output = "",
	mode = "highrr",
	position = "auto",
	scale = 1.0,
})
