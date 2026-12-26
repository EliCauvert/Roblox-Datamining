-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local EnumScreensModule = require(AppChat.EnumScreens)
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local ConversationOverlayContainerModule = require(script.Parent.ConversationOverlayContainer)

return function(_)
	-- upvalues: UseNavigationFunction (copy), ReactModule (copy), EnumScreensModule (copy), ConversationOverlayContainerModule (copy)
	local UseNavigationResult = UseNavigationFunction()
	local ConversationIdParam = UseNavigationResult and UseNavigationResult.getParam("conversationId", nil)
	
	return ReactModule.createElement(ConversationOverlayContainerModule, {
		conversationId = ConversationIdParam,
		dismissModal = ReactModule.useCallback(function()
			-- upvalues: UseNavigationResult (copy), EnumScreensModule (upval)
			if UseNavigationResult and UseNavigationResult.state.routeName == EnumScreensModule.ConversationOverlay then
				UseNavigationResult.goBack(UseNavigationResult.state.key)
			end
		end, { UseNavigationResult })
	})
end