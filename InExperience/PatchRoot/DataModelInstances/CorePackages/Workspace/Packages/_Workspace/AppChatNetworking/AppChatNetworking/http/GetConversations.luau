-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local HttpService = game:GetService("HttpService")
local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local Parent = AppChatNetworking.Parent
local ChatPlatformBaseUrlModule = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)
local Default = require(AppChatNetworking.url.HttpRequest).default
local Object = require(Parent.LuauPolyfill).Object
local GetFFlagEnableSocialCardsFunction = require(Parent.SharedFlags).GetFFlagEnableSocialCards
local FFlagAppChatEnableReactions = require(Parent.SharedFlags).FFlagAppChatEnableReactions
local Set = {
	include_participants = true,
	include_user_data = true,
	include_messages = true
}

return function(p1, p2, p3)
	-- upvalues: Default (copy), Object (copy), Set (copy), HttpService (copy), FFlagAppChatEnableReactions (copy), GetFFlagEnableSocialCardsFunction (copy), ChatPlatformBaseUrlModule (copy)
	local AssignResult = Object.assign({}, Set, p3 or {})
	
	return (p1 or Default)(`{ChatPlatformBaseUrlModule}/v1/get-conversations`, "POST", {
		postBody = HttpService:JSONEncode({
			ids = { p2 },
			include_participants = AssignResult.include_participants,
			include_user_data = AssignResult.include_user_data,
			include_messages = AssignResult.include_messages,
			check_for_group_up = if FFlagAppChatEnableReactions then AssignResult.check_for_group_up else nil,
			include_cards = if GetFFlagEnableSocialCardsFunction() then true else false
		})
	})
end