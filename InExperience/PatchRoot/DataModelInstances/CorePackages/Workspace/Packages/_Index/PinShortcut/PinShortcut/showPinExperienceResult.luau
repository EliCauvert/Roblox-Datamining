-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("PinShortcut").Parent
local CentralOverlayModule = require(Parent.CentralOverlay)
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local SetCentralOverlayFunction = CentralOverlayModule.Actions.SetCentralOverlay
local CentralOverlayType = RobloxAppEnumsModule.CentralOverlayType

return function(Callback: (any) -> (), Status, ExperienceName, p1)
	-- upvalues: SetCentralOverlayFunction (copy), CentralOverlayType (copy)
	Callback(SetCentralOverlayFunction(CentralOverlayType.PinExperienceResultSnackbar, {
		status = Status,
		experienceName = ExperienceName,
		onViewShortcut = if p1 then p1.onViewShortcut else nil,
		onRetry = if p1 then p1.onRetry else nil
	}))
end