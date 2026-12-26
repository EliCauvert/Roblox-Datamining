-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("SocialContextToasts").Parent
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local ReactModule = require(Parent.React)
local DeeplinkConfirmationModal = require(Parent.NotificationsCommon).DeeplinkConfirmationModal

return function()
	-- upvalues: UseSelectorFunction (copy), ReactModule (copy), DeeplinkConfirmationModal (copy)
	local UseSelectorResult = UseSelectorFunction(function(p1)
		return p1.ConfirmationModal
	end)
	
	return {
		DeeplinkConfirmationModal = UseSelectorResult and UseSelectorResult.isOpen and ReactModule.createElement(DeeplinkConfirmationModal, { closeCallback = UseSelectorResult.closeCallback })
	}
end