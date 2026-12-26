-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local NetworkRequests = script.Parent.networkRequests
local CreateGetPresencesFromUserIdsModule = require(NetworkRequests.createGetPresencesFromUserIds)
local CreateSetInvisibilityStatusModule = require(NetworkRequests.createSetInvisibilityStatus)
local _ = require(script.Parent.networkingPresenceTypes)

return function(p1)
	-- upvalues: CreateGetPresencesFromUserIdsModule (copy), CreateSetInvisibilityStatusModule (copy)
	return {
		GetPresencesFromUserIds = CreateGetPresencesFromUserIdsModule(p1),
		SetInvisibilityStatus = CreateSetInvisibilityStatusModule(p1)
	}
end