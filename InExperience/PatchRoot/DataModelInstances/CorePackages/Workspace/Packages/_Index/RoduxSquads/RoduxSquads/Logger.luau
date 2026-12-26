-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("RoduxSquads").Parent
local LumberyakModule = require(Parent.Lumberyak)
local FFlagDebugSquadLogsEnabled = require(Parent.SharedFlags).FFlagDebugSquadLogsEnabled
local RoduxSquads = LumberyakModule.Logger.new(nil, "RoduxSquads")
RoduxSquads:setContext({ prefix = "[RoduxSquads] - " })
RoduxSquads:addSink({
	maxLevel = if FFlagDebugSquadLogsEnabled then RoduxSquads.Levels.Debug else RoduxSquads.Levels.Warning,
	log = function(_, p1, _)
		print(p1)
	end
})

return RoduxSquads