-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AvatarLastEquippedState = nil
local ChangedLayeredMakeupSorting = false
local ShouldRevertLastEquippedState = true

return {
	getAvatarLastEquippedState = function()
		-- upvalues: AvatarLastEquippedState (ref)
		return AvatarLastEquippedState
	end,
	setAvatarLastEquippedState = function(Value)
		-- upvalues: AvatarLastEquippedState (ref)
		AvatarLastEquippedState = Value
	end,
	getChangedLayeredMakeupSorting = function()
		-- upvalues: ChangedLayeredMakeupSorting (ref)
		return ChangedLayeredMakeupSorting
	end,
	setChangedLayeredMakeupSorting = function(Value)
		-- upvalues: ChangedLayeredMakeupSorting (ref)
		ChangedLayeredMakeupSorting = Value
	end,
	getShouldRevertLastEquippedState = function()
		-- upvalues: ShouldRevertLastEquippedState (ref)
		return ShouldRevertLastEquippedState
	end,
	setShouldRevertLastEquippedState = function(Value)
		-- upvalues: ShouldRevertLastEquippedState (ref)
		ShouldRevertLastEquippedState = Value
	end
}