-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local NetworkRequests = script.Parent.networkRequests
local CreateGetTagsFromUserIdsModule = require(NetworkRequests.createGetTagsFromUserIds)
local CreateSetUserTagModule = require(NetworkRequests.createSetUserTag)
local _ = require(script.Parent.networkingAliasesTypes)

return function(p1)
	-- upvalues: CreateGetTagsFromUserIdsModule (copy), CreateSetUserTagModule (copy)
	return {
		GetTagsFromUserIds = CreateGetTagsFromUserIdsModule(p1),
		SetUserTag = CreateSetUserTagModule(p1)
	}
end