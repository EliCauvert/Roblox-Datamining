-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("Squads").Parent
local FFlagDebugSquadLogsEnabled = require(Parent.SharedFlags).FFlagDebugSquadLogsEnabled
local Squads = require(Parent.Lumberyak).Logger.new(nil, "Squads")
Squads:setContext({ prefix = "[Squads] - " })
Squads:addSink({
	maxLevel = if FFlagDebugSquadLogsEnabled then Squads.Levels.Debug else Squads.Levels.Warning,
	log = function(_, p1, _)
		print(p1)
	end
})

return Squads