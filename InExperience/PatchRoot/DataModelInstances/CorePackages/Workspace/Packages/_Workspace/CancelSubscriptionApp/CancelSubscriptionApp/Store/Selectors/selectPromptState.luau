-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local CancelSubscriptionApp = script:FindFirstAncestor("CancelSubscriptionApp")
local _ = require(CancelSubscriptionApp.Store.Types)
local _ = require(CancelSubscriptionApp.Enums.CancelUserSubscriptionAsyncPromptStateEnum)

return function(p1)
	return p1.promptState
end