-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local HttpService = game:GetService("HttpService")
local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local Parent = AppChatNetworking.Parent
local ChatPlatformBaseUrlModule = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)
local Default = require(AppChatNetworking.url.HttpRequest).default
local GetFFlagIsSquadEnabledFunction = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local GetFFlagEnableSocialCardsFunction = require(Parent.SharedFlags).GetFFlagEnableSocialCards

local function appendQueryArgs(ConversationsName, List)
	-- upvalues: HttpService (copy)
	local List1 = {}
	
	for i, Value in List do
		if Value ~= nil then
			table.insert(List1, `{HttpService:UrlEncode(i)}={HttpService:UrlEncode((tostring(Value)))}`)
		end
	end
	return if #List1 == 0 then ConversationsName else `{ConversationsName}?{table.concat(List1, "&")}`
end

return function(p1, p2)
	-- upvalues: Default (copy), GetFFlagEnableSocialCardsFunction (copy), GetFFlagIsSquadEnabledFunction (copy), appendQueryArgs (copy), ChatPlatformBaseUrlModule (copy)
	return (p1 or Default)(appendQueryArgs(`{ChatPlatformBaseUrlModule}/v1/get-user-conversations`, {
		include_user_data = true,
		cursor = if p2 == nil or p2 == "" then nil else p2,
		include_cards = if GetFFlagEnableSocialCardsFunction() then true else false,
		check_for_group_up = if GetFFlagIsSquadEnabledFunction() then true else false
	}), "GET")
end