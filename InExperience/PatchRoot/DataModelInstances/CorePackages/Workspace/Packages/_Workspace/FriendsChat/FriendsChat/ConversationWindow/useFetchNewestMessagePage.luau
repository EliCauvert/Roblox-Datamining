-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local ReactModule = require(Parent.React)
local ExpChatSharedModule = require(Parent.ExpChatShared)
local FetchMessagePageModule = require(Parent.AppChat.fetchMessagePage)
local FetchOlderMessagesModule = require(Parent.AppChat.fetchOlderMessages)
local GetConversationMessageListStoreModule = require(Parent.AppChat.GetConversationMessageListStore)
local FFlagFriendsChatPaginateOlderMessagesModule = require(FriendsChat.Flags.FFlagFriendsChatPaginateOlderMessages)
local NewResult = ExpChatSharedModule.Logger:new(script.Name)

local function hasStartedPagination(p1) --[[ Line: 24 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetConversationMessageListStoreModule (copy)
	local Metadata = GetConversationMessageListStoreModule(false).getMetadata(p1, false)
	
	return Metadata ~= nil and (Metadata.isLoading or (Metadata.nextPageCursor ~= nil or Metadata.fetchedOldest))
end

return function(p1, p2, p3): boolean
	-- upvalues: ReactModule (copy), FFlagFriendsChatPaginateOlderMessagesModule (copy), GetConversationMessageListStoreModule (copy), FetchOlderMessagesModule (copy), FetchMessagePageModule (copy), NewResult (copy), hasStartedPagination (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	ReactModule.useEffect(function()
		-- upvalues: p2 (copy), FFlagFriendsChatPaginateOlderMessagesModule (upval), p1 (copy), GetConversationMessageListStoreModule (upval), FetchOlderMessagesModule (upval), FetchMessagePageModule (upval), NewResult (upval), p3 (copy), UseStateResult2 (copy), hasStartedPagination (upval)
		if not p2 then return end
		local Flag = false
		local Flag1 = false
		local MessagePageModule = nil
		
		if FFlagFriendsChatPaginateOlderMessagesModule then
			if hasStartedPagination(p1) then
				Flag1 = true
			else
				MessagePageModule = FetchOlderMessagesModule(p1)
			end
		else
			Flag1 = true
		end
		if Flag1 then
			MessagePageModule = FetchMessagePageModule(p1, nil)
		end
		MessagePageModule:catch(function(Err)
			-- upvalues: Flag (ref), NewResult (upval), p1 (upval)
			if not Flag then
				NewResult:warning(`Failed to fetch conversation messages for {p1}: {tostring(Err)}`)
			end
		end):finally(function()
			-- upvalues: Flag (ref), p3 (upval), UseStateResult2 (upval), p1 (upval)
			if not Flag and p3 then
				UseStateResult2(p1)
			end
		end)
		
		return function()
			-- upvalues: Flag (ref)
			Flag = true
		end
	end, { p1, p2, p3 })
	
	return not p2 or (not p3 or UseStateResult == p1)
end