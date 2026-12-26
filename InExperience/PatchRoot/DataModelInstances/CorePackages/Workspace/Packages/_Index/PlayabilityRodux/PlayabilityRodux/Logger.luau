-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local PlayabilityRodux = require(script.Parent.Parent.Lumberyak).Logger.new(nil, "PlayabilityRodux")
PlayabilityRodux:addSink({
	maxLevel = PlayabilityRodux.Levels.Warning,
	log = function(_, p1, _)
		print(p1)
	end
})

return PlayabilityRodux