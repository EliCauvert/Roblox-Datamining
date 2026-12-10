local HttpService = game:GetService("HttpService")
local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local Parent = AppChatNetworking.Parent
local CHATPLATFORMBASEURLModule = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)
local Default = require(AppChatNetworking.url.HttpRequest).default
local GetFFlagEnableSocialCardsFunction = require(Parent.SharedFlags).GetFFlagEnableSocialCards
local FFlagAppChatRefreshHistoryOnPush = require(Parent.SharedFlags).FFlagAppChatRefreshHistoryOnPush

return function(p1, Input, Input1, p2)
	-- upvalues: Default (copy), HttpService (copy), GetFFlagEnableSocialCardsFunction (copy), FFlagAppChatRefreshHistoryOnPush (copy), CHATPLATFORMBASEURLModule (copy)
	local Callback = p1 or Default
	local ConversationName: string = `conversation_id={HttpService:UrlEncode(Input)}`
	
	if Input1 ~= nil and Input1 ~= "" then
		ConversationName = `{ConversationName}&cursor={HttpService:UrlEncode(Input1)}`
	end
	local IncludeName: string = `{ConversationName}&include_cards={if GetFFlagEnableSocialCardsFunction() then "true" else "false"}`
	
	if FFlagAppChatRefreshHistoryOnPush and p2 then
		IncludeName ..= "&include_reactions=true"
	end
	return Callback(`{CHATPLATFORMBASEURLModule}/v1/get-conversation-messages?{IncludeName}`, "GET")
end