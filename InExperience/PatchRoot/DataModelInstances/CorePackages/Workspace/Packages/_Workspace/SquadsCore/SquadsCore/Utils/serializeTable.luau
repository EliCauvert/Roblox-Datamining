-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("SquadsCore").Parent
local HttpService = game:GetService("HttpService")
local FFlagDebugSquadLogsEnabled = require(Parent.SharedFlags).FFlagDebugSquadLogsEnabled

return function(Input)
	-- upvalues: FFlagDebugSquadLogsEnabled (copy), HttpService (copy)
	if FFlagDebugSquadLogsEnabled then
		return HttpService:JSONEncode(Input)
	else
		return Input
	end
end