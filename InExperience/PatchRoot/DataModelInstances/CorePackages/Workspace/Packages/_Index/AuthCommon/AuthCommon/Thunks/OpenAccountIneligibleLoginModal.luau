-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local SetCentralOverlayFunction = require(Parent.CentralOverlay).Actions.SetCentralOverlay

return function(OnDismiss, PortalToFoundationOverlay, p1)
	-- upvalues: SetCentralOverlayFunction (copy), CentralOverlayType (copy)
	return function(p2)
		-- upvalues: p1 (copy), SetCentralOverlayFunction (upval), CentralOverlayType (upval), OnDismiss (copy), PortalToFoundationOverlay (copy)
		local p3 = p1 or {}
		p2:dispatch(SetCentralOverlayFunction(CentralOverlayType.AccountIneligibleLoginModal, {
			onDismiss = OnDismiss,
			portalToFoundationOverlay = PortalToFoundationOverlay,
			titleKey = p3.titleKey,
			descriptionKey = p3.descriptionKey,
			actionKey = p3.actionKey
		}))
	end
end