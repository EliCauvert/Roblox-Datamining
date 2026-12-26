-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local GameDetailRodux = require(script:FindFirstAncestor("GameDetailRodux").Parent.Lumberyak).Logger.new(nil, "GameDetailRodux")
GameDetailRodux:addSink({
	maxLevel = GameDetailRodux.Levels.Warning,
	log = function(_, p1, _)
		print(p1)
	end
})

return GameDetailRodux