-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("SquadsCore").Parent
local FFlagDebugSquadLogsEnabled = require(Parent.SharedFlags).FFlagDebugSquadLogsEnabled
local SquadsCore = require(Parent.Lumberyak).Logger.new(nil, "SquadsCore")
SquadsCore:setContext({ prefix = "[SquadsCore] - " })
SquadsCore:addSink({
	maxLevel = if FFlagDebugSquadLogsEnabled then SquadsCore.Levels.Debug else SquadsCore.Levels.Warning,
	log = function(_, p1, _)
		print(p1)
	end
})

return SquadsCore