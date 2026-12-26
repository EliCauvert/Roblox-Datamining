-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local GetConversationListStoreModule = require(AppChat.Stores.GetConversationListStore)
local Flags = {
	oldestConversationIsFetched = false,
	isFetchingConversations = false
}

return function(Enabled)
	-- upvalues: GetConversationListStoreModule (copy), ReactModule (copy), SignalsModule (copy), Flags (copy), SignalsReactModule (copy)
	local ConversationListStoreModule = GetConversationListStoreModule(false)
	local IsEnabled = Enabled ~= false
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), IsEnabled (copy), ConversationListStoreModule (copy)
		return SignalsModule.createComputed(function(p1)
			-- upvalues: IsEnabled (upval), ConversationListStoreModule (upval)
			if IsEnabled then
				return ConversationListStoreModule.getConversations(p1)
			else
				return {}
			end
		end)
	end, { ConversationListStoreModule, IsEnabled })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), IsEnabled (copy), Flags (upval), ConversationListStoreModule (copy)
		return SignalsModule.createComputed(function(p1)
			-- upvalues: IsEnabled (upval), Flags (upval), ConversationListStoreModule (upval)
			if IsEnabled then
				return ConversationListStoreModule.getListStatus(p1)
			else
				return Flags
			end
		end)
	end, { ConversationListStoreModule, IsEnabled })
	
	return {
		items = SignalsReactModule.useSignalState(UseMemoResult),
		listStatus = SignalsReactModule.useSignalState(UseMemoResult1)
	}
end