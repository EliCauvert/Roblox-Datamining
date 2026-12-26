-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local RoduxModule = require(script:FindFirstAncestor("UserBlockingRodux").Parent.Rodux)

return {
	mockBlockUserById = "BLOCK_USER_BY_ID_SUCCEEDED_ACTION",
	mockUnblockUserById = "UNBLOCK_USER_BY_ID_SUCCEEDED_ACTION",
	mockIsBlockedById = "IS_BLOCKED_BY_ID_SUCCEEDED_ACTION",
	mockBlockUserByIdAction = RoduxModule.makeActionCreator("BLOCK_USER_BY_ID_SUCCEEDED_ACTION", function(p1)
		return { responseBody = {}, namedIds = { users = p1.userId } }
	end),
	mockUnblockUserByIdAction = RoduxModule.makeActionCreator("UNBLOCK_USER_BY_ID_SUCCEEDED_ACTION", function(p1)
		return { responseBody = {}, namedIds = { users = p1.userId } }
	end),
	mockIsBlockedByIdAction = RoduxModule.makeActionCreator("IS_BLOCKED_BY_ID_SUCCEEDED_ACTION", function(p1)
		return { responseBody = true, namedIds = { users = p1.userId } }
	end)
}