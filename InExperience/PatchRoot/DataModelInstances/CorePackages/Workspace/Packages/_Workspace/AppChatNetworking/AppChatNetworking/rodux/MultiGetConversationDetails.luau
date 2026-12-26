-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local Parent = AppChatNetworking.Parent
local ChatPlatformBaseUrlModule = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)
local GetFFlagEnableSocialCardsFunction = require(Parent.SharedFlags).GetFFlagEnableSocialCards

return require(script.Parent.RoduxNetworking).POST(script.Name, function(Callback, Ids)
	-- upvalues: ChatPlatformBaseUrlModule (copy), GetFFlagEnableSocialCardsFunction (copy)
	return Callback(ChatPlatformBaseUrlModule):path("v1"):path("get-conversations"):body({
		include_participants = true,
		include_user_data = true,
		include_messages = true,
		check_for_group_up = true,
		ids = Ids,
		include_cards = if GetFFlagEnableSocialCardsFunction() then true else false
	}):setStatusIds(Ids)
end)