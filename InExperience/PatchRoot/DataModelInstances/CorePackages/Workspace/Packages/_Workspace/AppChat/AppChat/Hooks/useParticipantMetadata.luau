local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local GetConversationStoreModule = require(AppChat.Stores.GetConversationStore)

return function(p1)
	-- upvalues: GetConversationStoreModule (copy), ReactModule (copy), SignalsModule (copy), UseSignalStateFunction (copy)
	local ConversationStoreModule = GetConversationStoreModule(false)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), p1 (copy), ConversationStoreModule (copy)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: p1 (upval), ConversationStoreModule (upval)
			return if p1 then ConversationStoreModule.getParticipantMetadata(p1, p2) else nil
		end)
	end, { ConversationStoreModule, p1 or false })
	UseSignalStateFunction(UseMemoResult)
	
	return UseMemoResult(false)
end