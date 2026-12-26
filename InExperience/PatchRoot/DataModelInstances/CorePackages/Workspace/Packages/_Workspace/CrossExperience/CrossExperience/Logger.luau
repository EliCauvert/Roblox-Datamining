-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Lumberyak = require(script:FindFirstAncestor("CrossExperience").dependencies).Lumberyak
local CrossExperience = Lumberyak.Logger.new(nil, "CrossExperience")
CrossExperience:addSink({
	maxLevel = game:DefineFastString("CrossExpEventLoggingLevel", Lumberyak.Logger.Levels.Error),
	log = function(_, p1, _)
		print(p1)
	end
})

return CrossExperience