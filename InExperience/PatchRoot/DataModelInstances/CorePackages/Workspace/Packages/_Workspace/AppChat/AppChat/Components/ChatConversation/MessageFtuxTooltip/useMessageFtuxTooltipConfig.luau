-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local UserInputService = game:GetService("UserInputService")
local Methods = {
	[require(script.Parent.MessageFtuxTooltipVariant).Replies] = function()
		-- upvalues: UserInputService (copy)
		return {
			storageKey = "AppChatEnableRepliesUIFtuxTooltip",
			textKey = if UserInputService.TouchEnabled and not UserInputService.MouseEnabled then "Feature.Chat.Label.SwipeToReplyTooltip" else "Feature.Chat.Label.HoverToReplyTooltip"
		}
	end
}

return function(p1)
	-- upvalues: Methods (copy)
	return Methods[p1]()
end