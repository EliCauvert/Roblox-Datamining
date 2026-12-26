-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script.Parent.Parent.EventType)
local VRHub = require(game:GetService("CorePackages").Workspace.Packages.VrCommon).VRHub

return {
	Name = "LeaveGameIconHighlightEvent",
	StartEvent = function()
		-- upvalues: VRHub (copy)
		VRHub:SetShowHighlightedLeaveGameIconToggled(true)
	end,
	StopEvent = function()
		-- upvalues: VRHub (copy)
		VRHub:SetShowHighlightedLeaveGameIconToggled(false)
	end
}