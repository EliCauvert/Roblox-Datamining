local SocialCommon = script:FindFirstAncestor("SocialCommon")
local SignalsReactModule = require(SocialCommon.Parent.SignalsReact)
local ChatEntryOptionModule = require(SocialCommon.Enums.ChatEntryOption)
local GetChatEntryConfigStoreModule = require(SocialCommon.Stores.GetChatEntryConfigStore)
local _ = require(script.Parent.ChatEntryDebugConfigView)
local list = {
	{
		label = "Enable chat in floating window",
		option = ChatEntryOptionModule.ChatInWindow
	},
	{
		label = "Enable chat in peek view (no pinning, wins over floating window)",
		option = ChatEntryOptionModule.ChatInPeekView
	},
	{
		label = "Enable \"Chat\" buttons on the Friends page",
		option = ChatEntryOptionModule.FriendsPageChatButton
	},
	{
		label = "Enable pin chat (collapse to a floating bubble)",
		option = ChatEntryOptionModule.PinChat
	},
	{
		label = "Enable multiple pinned chats (a bubble per chat)",
		option = ChatEntryOptionModule.MultiplePinnedChats
	}
}

return function()
	-- upvalues: GetChatEntryConfigStoreModule (copy), SignalsReactModule (copy), list (copy)
	local ChatEntryConfigStoreModule = GetChatEntryConfigStoreModule()
	local UseSignalStateResult = SignalsReactModule.useSignalState(ChatEntryConfigStoreModule.getOptions)
	local Options = {}
	
	for _, value in list do
		table.insert(Options, {
			option = value.option,
			label = value.label,
			isChecked = UseSignalStateResult[value.option] == true
		})
	end
	return {
		title = "Chat entry (debug)",
		description = "Chooses how chat is reached from the Friends page and profiles. Uncheck all for production behavior. Pin chat needs the floating window, and multiple pinned chats need pin chat. Resets when the app restarts.",
		options = Options,
		onToggleOption = ChatEntryConfigStoreModule.setOption
	}
end