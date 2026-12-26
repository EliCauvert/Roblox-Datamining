-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local IsUserChatEnabledModule = require(script:FindFirstAncestor("ExpChat").isUserChatEnabled)

return function(p1)
	-- upvalues: IsUserChatEnabledModule (copy)
	return IsUserChatEnabledModule(p1) or p1 == "NoOne"
end