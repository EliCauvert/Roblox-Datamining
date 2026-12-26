-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Signal, Signal2 = require(script:FindFirstAncestor("LocalUserIdStore").Parent.Signals).createSignal("")

return {
	getCurrentUserId = Signal,
	setCurrentUserId = Signal2,
	reset = function()
		-- upvalues: Signal2 (copy)
		Signal2("")
	end
}