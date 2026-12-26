-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local Signal, Signal2 = require(script:FindFirstAncestor("ProfilePlatformCommon").Parent.Signals).createSignal(0)

return {
	notifyProfileRefresh = function()
		-- upvalues: Signal2 (copy)
		Signal2(os.clock())
	end,
	getProfileRefreshSignal = Signal
}