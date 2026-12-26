-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("ExpChatIntegration").Parent
local SignalsModule = require(Parent.Signals)
local FFlagFriendsChatSuggestedUsersXSmallRows = require(Parent.SharedFlags).FFlagFriendsChatSuggestedUsersXSmallRows
local _ = require(script.Parent.ChatPlatformTypes)
local CreateDefaultChatPlatformValueModule = require(script.Parent.createDefaultChatPlatformValue)

return function(p1)
	-- upvalues: CreateDefaultChatPlatformValueModule (copy), SignalsModule (copy), FFlagFriendsChatSuggestedUsersXSmallRows (copy)
	local p2 = p1 or {}
	local DefaultChatPlatformValueModule = CreateDefaultChatPlatformValueModule()
	local GetChatInputBarSettings = if p2.chatInputBarSettings == nil then DefaultChatPlatformValueModule.getChatInputBarSettings else SignalsModule.createSignal(p2.chatInputBarSettings)
	local GetInterpolators = if p2.interpolators == nil then DefaultChatPlatformValueModule.getInterpolators else SignalsModule.createSignal(p2.interpolators)
	local GetTransparencyStore: (any) -> any = DefaultChatPlatformValueModule.getTransparencyStore
	local TransparencyStore = p2.transparencyStore
	
	if TransparencyStore ~= nil then
		GetTransparencyStore = function(_)
			-- upvalues: TransparencyStore (copy)
			return TransparencyStore
		end
	end
	return {
		getChatWindowWidth = if FFlagFriendsChatSuggestedUsersXSmallRows then p2.getChatWindowWidth or DefaultChatPlatformValueModule.getChatWindowWidth else nil,
		getChatInputBarSettings = GetChatInputBarSettings,
		chatWindowSettings = p2.chatWindowSettings or DefaultChatPlatformValueModule.chatWindowSettings,
		getInterpolators = GetInterpolators,
		getTransparencyStore = GetTransparencyStore
	}
end