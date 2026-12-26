-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script.Parent.networkingCallTypes)
local NetworkRequests = script.Parent.networkRequests
local CreateGetCallHistoryModule = require(NetworkRequests.createGetCallHistory)
local CreateGetSuggestedCalleesModule = require(NetworkRequests.createGetSuggestedCallees)

return function(p1)
	-- upvalues: CreateGetCallHistoryModule (copy), CreateGetSuggestedCalleesModule (copy)
	return {
		GetCallHistory = CreateGetCallHistoryModule(p1),
		GetSuggestedCallees = CreateGetSuggestedCalleesModule(p1)
	}
end