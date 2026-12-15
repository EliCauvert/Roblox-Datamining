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