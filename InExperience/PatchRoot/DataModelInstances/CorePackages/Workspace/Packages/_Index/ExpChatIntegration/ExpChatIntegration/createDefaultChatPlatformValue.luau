local Parent = script:FindFirstAncestor("ExpChatIntegration").Parent
local SignalsModule = require(Parent.Signals)
local FFlagFriendsChatSuggestedUsersXSmallRows = require(Parent.SharedFlags).FFlagFriendsChatSuggestedUsersXSmallRows
local _ = require(script.Parent.ChatPlatformTypes)
local ChatWindowSettings = {
	ChatWindowBackgroundTransparency = 0.3,
	ChatWindowMaxWidth = 600,
	ChatWindowMaxHeight = 400,
	ChatWindowBackgroundColor3 = Color3.fromRGB(34, 34, 34)
}
local config = {
	getBackgroundColor = function(Frame)
		return Frame.BackgroundColor3
	end,
	getBackgroundTransparency = function(Frame)
		return Frame.BackgroundTransparency
	end
}
local config1 = {
	setTextboxFocus = function() end,
	clearTextboxFocus = function() end,
	setDictationActive = function() end,
	clearDictationActive = function() end
}

return function()
	-- upvalues: FFlagFriendsChatSuggestedUsersXSmallRows (copy), SignalsModule (copy), ChatWindowSettings (copy), config (copy), config1 (copy)
	return {
		getChatWindowWidth = if FFlagFriendsChatSuggestedUsersXSmallRows then SignalsModule.createSignal(nil) else nil,
		getChatInputBarSettings = SignalsModule.createSignal({}),
		chatWindowSettings = ChatWindowSettings,
		getInterpolators = SignalsModule.createSignal(config),
		getTransparencyStore = function(_)
			-- upvalues: config1 (upval)
			return config1
		end
	}
end