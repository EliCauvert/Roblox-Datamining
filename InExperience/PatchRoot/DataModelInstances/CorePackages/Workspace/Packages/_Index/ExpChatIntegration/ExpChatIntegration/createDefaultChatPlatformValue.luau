-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script:FindFirstAncestor("ExpChatIntegration").Parent
local SignalsModule = require(Parent.Signals)
local FFlagFriendsChatSuggestedUsersXSmallRows = require(Parent.SharedFlags).FFlagFriendsChatSuggestedUsersXSmallRows
local _ = require(script.Parent.ChatPlatformTypes)
local ChatWindowConfig = {
	ChatWindowBackgroundTransparency = 0.3,
	ChatWindowMaxWidth = 600,
	ChatWindowMaxHeight = 400,
	ChatWindowBackgroundColor3 = Color3.fromRGB(34, 34, 34)
}
local Methods = {
	getBackgroundColor = function(Frame)
		return Frame.BackgroundColor3
	end,
	getBackgroundTransparency = function(Frame)
		return Frame.BackgroundTransparency
	end
}
local Methods1 = {
	setTextboxFocus = function() end,
	clearTextboxFocus = function() end,
	setDictationActive = function() end,
	clearDictationActive = function() end
}

return function()
	-- upvalues: FFlagFriendsChatSuggestedUsersXSmallRows (copy), SignalsModule (copy), ChatWindowConfig (copy), Methods (copy), Methods1 (copy)
	return {
		getChatWindowWidth = if FFlagFriendsChatSuggestedUsersXSmallRows then SignalsModule.createSignal(nil) else nil,
		getChatInputBarSettings = SignalsModule.createSignal({}),
		chatWindowSettings = ChatWindowConfig,
		getInterpolators = SignalsModule.createSignal(Methods),
		getTransparencyStore = function(_)
			-- upvalues: Methods1 (upval)
			return Methods1
		end
	}
end