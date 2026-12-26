-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Map = {
	["grinning-face"] = "😀",
	["waving-hand"] = "👋",
	["thumbs-up"] = "👍",
	["party-popper"] = "🎉"
}

return {
	names = {
		"grinning-face",
		"waving-hand",
		"thumbs-up",
		"party-popper"
	},
	unicodeOf = function(p1)
		-- upvalues: Map (copy)
		return Map[p1]
	end
}