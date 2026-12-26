-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local LocalUserIdStore = require(script:FindFirstAncestor("BuildExperience").Parent.LocalUserIdStore).LocalUserIdStore
local Flag = false
local CurrentUserId = nil

return {
	hasShown = function(): boolean
		-- upvalues: Flag (ref), CurrentUserId (ref), LocalUserIdStore (copy)
		return Flag and CurrentUserId == LocalUserIdStore.getCurrentUserId(false)
	end,
	markShown = function()
		-- upvalues: Flag (ref), CurrentUserId (ref), LocalUserIdStore (copy)
		Flag = true
		CurrentUserId = LocalUserIdStore.getCurrentUserId(false)
	end,
	reset = function()
		-- upvalues: Flag (ref), CurrentUserId (ref)
		Flag = false
		CurrentUserId = nil
	end
}