-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local ReactModule = require(Parent.React)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local GetFriendsChatNavigationStoreModule = require(FriendsChat.Stores.GetFriendsChatNavigationStore)
local FFlagFriendsChatConversationListFocusNav = require(Parent.SharedFlags).FFlagFriendsChatConversationListFocusNav

return function(p1, p2)
	-- upvalues: ReactModule (copy), ReactFocusNavigationModule (copy), FFlagFriendsChatConversationListFocusNav (copy), GetFriendsChatNavigationStoreModule (copy)
	local UseContextResult = ReactModule.useContext(ReactFocusNavigationModule.FocusNavigationContext)
	ReactModule.useEffect(function()
		-- upvalues: FFlagFriendsChatConversationListFocusNav (upval), UseContextResult (copy), GetFriendsChatNavigationStoreModule (upval), p1 (copy), p2 (copy)
		if not FFlagFriendsChatConversationListFocusNav or UseContextResult == nil then return end
		local FriendsChatNavigationStoreModule = GetFriendsChatNavigationStoreModule(false)
		
		local function isInsideWindow(Object) --[[ Line: 29 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: p1 (upval), p2 (upval)
			if Object == nil then
				return false
			else
				local Current = p1.current
				local Current1 = p2.current
				
				return if Current == nil then Current1 ~= nil and Object:IsDescendantOf(Current1) else Object:IsDescendantOf(Current) or Current1 ~= nil and Object:IsDescendantOf(Current1)
			end
		end
		
		local Value = UseContextResult.focusedGuiObject:getValue()
		local SubscribeResult = UseContextResult.focusedGuiObject:subscribe(function(p3)
			-- upvalues: p1 (upval), p2 (upval), Value (ref), FriendsChatNavigationStoreModule (copy), isInsideWindow (copy)
			local IsInsideWindow = isInsideWindow(p3)
			if IsInsideWindow and Value ~= nil then
				local Value1 = Value
				local IsInsideWindow1 = isInsideWindow(Value1)
				if not IsInsideWindow1 then
					FriendsChatNavigationStoreModule.requestFocusInputBar()
				end
			end
			Value = p3
		end)
		
		return function()
			-- upvalues: SubscribeResult (copy)
			SubscribeResult:unsubscribe()
		end
	end, { UseContextResult })
end