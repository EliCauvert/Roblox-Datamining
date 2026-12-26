-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local NetworkRequests = script.Parent.networkRequests
local CreateGetBlockedUsersModule = require(NetworkRequests.createGetBlockedUsers)
local CreateBlockUserByIdModule = require(NetworkRequests.createBlockUserById)
local CreateUnblockUserByIdModule = require(NetworkRequests.createUnblockUserById)
local CreateIsBlockedByIdModule = require(NetworkRequests.createIsBlockedById)

return function(p1)
	-- upvalues: CreateGetBlockedUsersModule (copy), CreateBlockUserByIdModule (copy), CreateUnblockUserByIdModule (copy), CreateIsBlockedByIdModule (copy)
	return {
		GetBlockedUsers = CreateGetBlockedUsersModule(p1),
		BlockUserById = CreateBlockUserByIdModule(p1),
		UnblockUserById = CreateUnblockUserByIdModule(p1),
		IsBlockedById = CreateIsBlockedByIdModule(p1)
	}
end