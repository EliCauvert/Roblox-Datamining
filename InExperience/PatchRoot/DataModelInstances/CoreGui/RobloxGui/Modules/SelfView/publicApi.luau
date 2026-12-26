-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local SelfViewVisibilityUpdatedSignalModule = require(game:GetService("CoreGui").RobloxGui.Modules.SelfView.selfViewVisibilityUpdatedSignal)
local SelfViewIsOpenAndVisible = false

return {
	getSelfViewIsOpenAndVisible = function()
		-- upvalues: SelfViewIsOpenAndVisible (ref)
		return SelfViewIsOpenAndVisible
	end,
	setSelfViewIsOpenAndVisible = function(Value)
		-- upvalues: SelfViewIsOpenAndVisible (ref), SelfViewVisibilityUpdatedSignalModule (copy)
		SelfViewIsOpenAndVisible = Value
		SelfViewVisibilityUpdatedSignalModule:fire()
	end
}