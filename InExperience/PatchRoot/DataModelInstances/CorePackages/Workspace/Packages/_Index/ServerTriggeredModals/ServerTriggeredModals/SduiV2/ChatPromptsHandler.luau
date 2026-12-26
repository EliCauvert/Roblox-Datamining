-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("ServerTriggeredModals").Parent
local ReactModule = require(Parent.React)
local NotificationsUpsellModule = require(Parent.NotificationsUpsell)
local UsePushPermissionClientAttributesFunction = NotificationsUpsellModule.usePushPermissionClientAttributes
local UseOpenPendingLegacyUpsellFunction = NotificationsUpsellModule.ChatPushUpsellLegacyPrompt.useOpenPendingLegacyUpsell
local PromptsHandler = require(script.Parent.PromptsHandler).PromptsHandler
local PromptsEntryPointModule = require(script.Parent.PromptsEntryPoint)

return function()
	-- upvalues: UsePushPermissionClientAttributesFunction (copy), UseOpenPendingLegacyUpsellFunction (copy), ReactModule (copy), PromptsHandler (copy), PromptsEntryPointModule (copy)
	local UsePushPermissionClientAttributesResult = UsePushPermissionClientAttributesFunction()
	UseOpenPendingLegacyUpsellFunction()
	
	if UsePushPermissionClientAttributesResult == nil then
		return nil
	else
		return ReactModule.createElement(PromptsHandler, {
			entryPoint = PromptsEntryPointModule.ChatLandingOpen,
			clientAttributes = UsePushPermissionClientAttributesResult
		})
	end
end