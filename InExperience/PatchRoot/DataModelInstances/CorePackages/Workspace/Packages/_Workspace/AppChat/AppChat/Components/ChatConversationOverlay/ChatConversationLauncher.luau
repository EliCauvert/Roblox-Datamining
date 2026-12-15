local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local GetChatWindowStoreModule = require(AppChat.Stores.GetChatWindowStore)
local GetChatEntryConfigStoreFunction = require(Parent.SocialCommon).Stores.GetChatEntryConfigStore

return function(p1)
	-- upvalues: UseDispatchFunction (copy), ReactModule (copy), GetChatWindowStoreModule (copy), GetChatEntryConfigStoreFunction (copy)
	local UseDispatchResult = UseDispatchFunction()
	ReactModule.useEffect(function()
		-- upvalues: GetChatWindowStoreModule (upval), p1 (copy), GetChatEntryConfigStoreFunction (upval), UseDispatchResult (copy)
		GetChatWindowStoreModule().open({ userId = p1.userId, openedAt = p1.openedAt }, GetChatEntryConfigStoreFunction().getAllowMultiplePinnedChats(false))
		UseDispatchResult(p1.closeCentralOverlayThunk())
	end, {
		UseDispatchResult,
		p1.userId,
		p1.openedAt,
		p1.closeCentralOverlayThunk
	})
	
	return nil
end