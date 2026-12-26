-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("DiscoveryRouting").Parent
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local SetCentralOverlayFunction = require(Parent.CentralOverlay).Actions.SetCentralOverlay

return function(TitleText, BodyText, ActionButtonText, CancelButtonText, OnActionButtonClick, OnCancelButtonClick, OnCloseModal)
	-- upvalues: SetCentralOverlayFunction (copy), CentralOverlayType (copy)
	return function(p1)
		-- upvalues: SetCentralOverlayFunction (upval), CentralOverlayType (upval), TitleText (copy), BodyText (copy), ActionButtonText (copy), CancelButtonText (copy), OnActionButtonClick (copy), OnCancelButtonClick (copy), OnCloseModal (copy)
		p1:dispatch(SetCentralOverlayFunction(CentralOverlayType.PlayButtonUpsellDialog, {
			titleText = TitleText,
			bodyText = BodyText,
			actionButtonText = ActionButtonText,
			cancelButtonText = CancelButtonText,
			onActionButtonClick = OnActionButtonClick,
			onCancelButtonClick = OnCancelButtonClick,
			onCloseModal = OnCloseModal
		}))
	end
end