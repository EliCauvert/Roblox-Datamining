-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local ReactModule = require(Parent.React)
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local MessageContextMenuContainerModule = require(script.Parent.MessageContextMenuContainer)

function MessageContextMenuScreen()
	-- upvalues: UseNavigationFunction (copy), ReactModule (copy), MessageContextMenuContainerModule (copy)
	local UseNavigationResult = UseNavigationFunction()
	
	return ReactModule.createElement(MessageContextMenuContainerModule, {
		messageId = UseNavigationResult.getParam("messageId"),
		conversationId = UseNavigationResult.getParam("conversationId"),
		inputBoxRef = UseNavigationResult.getParam("inputBoxRef")
	})
end

return MessageContextMenuScreen