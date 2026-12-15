local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local GetConversationStoreModule = require(AppChat.Stores.GetConversationStore)

return function(p1, Callback, p2)
	-- upvalues: GetConversationStoreModule (copy), ReactModule (copy), SignalsModule (copy), UseSignalStateFunction (copy)
	local ConversationStoreModule = GetConversationStoreModule(false)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), p1 (copy), ConversationStoreModule (copy), Callback (copy), p2 (copy)
		return SignalsModule.createComputed(function(p3)
			-- upvalues: p1 (upval), ConversationStoreModule (upval), Callback (upval)
			return Callback(if p1 then ConversationStoreModule.getConversation(p1, p3) else nil)
		end, p2)
	end, {
		ConversationStoreModule,
		p1 or false,
		Callback,
		p2 or false
	})
	UseSignalStateFunction(UseMemoResult)
	
	return UseMemoResult(false)
end