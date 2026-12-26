-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script.Parent.ReactionAnimation)
local Map = {
	crying = {
		name = "sob",
		frameCount = 91,
		frameSize = 48,
		internalPadding = 2,
		padding = 24,
		stride = 72,
		columns = 14,
		rows = 7,
		sheetWidth = 984,
		sheetHeight = 480,
		fps = 45
	},
	fire = {
		name = "fire",
		frameCount = 91,
		frameSize = 48,
		internalPadding = 2,
		padding = 24,
		stride = 72,
		columns = 14,
		rows = 7,
		sheetWidth = 984,
		sheetHeight = 480,
		fps = 45
	},
	heart = {
		name = "love",
		frameCount = 91,
		frameSize = 48,
		internalPadding = 2,
		padding = 24,
		stride = 72,
		columns = 14,
		rows = 7,
		sheetWidth = 984,
		sheetHeight = 480,
		fps = 45
	},
	["laugh-joy"] = {
		name = "joy",
		frameCount = 91,
		frameSize = 48,
		internalPadding = 0,
		padding = 24,
		stride = 72,
		columns = 14,
		rows = 7,
		sheetWidth = 984,
		sheetHeight = 480,
		fps = 45
	},
	skull = {
		name = "skull",
		frameCount = 91,
		frameSize = 48,
		internalPadding = 2,
		padding = 24,
		stride = 72,
		columns = 14,
		rows = 7,
		sheetWidth = 984,
		sheetHeight = 480,
		fps = 45
	},
	["thumbs-up"] = {
		name = "like",
		frameCount = 91,
		frameSize = 48,
		internalPadding = 2,
		padding = 24,
		stride = 72,
		columns = 14,
		rows = 7,
		sheetWidth = 984,
		sheetHeight = 480,
		fps = 45
	},
	wow = {
		name = "wow",
		frameCount = 91,
		frameSize = 48,
		internalPadding = 2,
		padding = 24,
		stride = 72,
		columns = 14,
		rows = 7,
		sheetWidth = 984,
		sheetHeight = 480,
		fps = 45
	}
}

return function(p1)
	-- upvalues: Map (copy)
	return Map[p1]
end