-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("DiscoveryRouting").Parent
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local SetCentralOverlayFunction = require(Parent.CentralOverlay).Actions.SetCentralOverlay

return function(Title, Body, CloseAlert, ButtonText, ShowCloseButton)
	-- upvalues: SetCentralOverlayFunction (copy), CentralOverlayType (copy)
	return function(p1)
		-- upvalues: SetCentralOverlayFunction (upval), CentralOverlayType (upval), Title (copy), Body (copy), CloseAlert (copy), ButtonText (copy), ShowCloseButton (copy)
		p1:dispatch(SetCentralOverlayFunction(CentralOverlayType.CloseOnlyInteractiveAlert, {
			title = Title,
			body = Body,
			closeAlert = CloseAlert,
			buttonText = ButtonText,
			showCloseButton = ShowCloseButton
		}))
	end
end