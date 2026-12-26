-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local CrossExperienceVoice = require(script:FindFirstAncestor("CrossExperienceVoice").dependencies).Lumberyak.Logger.new(nil, "CrossExperienceVoice")
CrossExperienceVoice:addSink({
	maxLevel = CrossExperienceVoice.Levels.Info,
	log = function(_, p1, _)
		print(p1)
	end
})

return CrossExperienceVoice