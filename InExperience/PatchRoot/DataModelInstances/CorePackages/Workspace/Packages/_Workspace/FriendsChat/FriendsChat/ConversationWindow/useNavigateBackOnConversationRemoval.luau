-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local ExpChatConversationListAdapterModule = require(script.Parent.Parent.ConversationList.ExpChatConversationListAdapter)

return function(p1)
	-- upvalues: ExpChatConversationListAdapterModule (copy), ReactModule (copy), SignalsModule (copy), SignalsReactModule (copy)
	local ConversationId = p1.conversationId
	local OnBackFunction = p1.onBack
	local ConversationStore = ExpChatConversationListAdapterModule.getConversationStore()
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), ConversationStore (copy), ConversationId (copy)
		return SignalsModule.createComputed(function(p2): boolean
			-- upvalues: ConversationStore (upval), ConversationId (upval)
			return ConversationStore.getConversation(ConversationId, p2) ~= nil
		end)
	end, { ConversationStore, ConversationId })))
	local UseRefResult = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy)
		UseRefResult.current = false
	end, { ConversationId })
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult (copy), UseRefResult (copy), OnBackFunction (copy)
		if UseSignalStateResult then
			UseRefResult.current = true
			
			return
		end
		if UseRefResult.current and OnBackFunction then
			UseRefResult.current = false
			OnBackFunction()
		end
	end, { UseSignalStateResult, OnBackFunction })
end