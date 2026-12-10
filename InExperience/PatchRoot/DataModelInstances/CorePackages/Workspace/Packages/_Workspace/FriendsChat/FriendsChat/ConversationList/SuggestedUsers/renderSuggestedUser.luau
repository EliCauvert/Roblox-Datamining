local Parent = script:FindFirstAncestor("FriendsChat").Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.AppChat.ConversationListTrailingItems)
local FriendRequestRowContainerModule = require(script.Parent.FriendRequestRow.FriendRequestRowContainer)
local InServerUserRowContainerModule = require(script.Parent.InServerUserRow.InServerUserRowContainer)
local SuggestedUserRowPlaceholderModule = require(script.Parent.SuggestedUserRowPlaceholder)

local function ImpressionRowObserver(p1)
	-- upvalues: ReactModule (copy)
	local UseRefResult = ReactModule.useRef(p1.onRowMounted)
	UseRefResult.current = p1.onRowMounted
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy)
		UseRefResult.current()
	end, {})
	
	return p1.children
end

local function wrapWithImpressionObserver(Element, OnRowMounted)
	-- upvalues: ReactModule (copy), ImpressionRowObserver (copy)
	return if OnRowMounted == nil then Element else ReactModule.createElement(ImpressionRowObserver, { onRowMounted = OnRowMounted }, Element)
end

return function(p1, OnConversationActivated, OnRowMounted)
	-- upvalues: ReactModule (copy), SuggestedUserRowPlaceholderModule (copy), wrapWithImpressionObserver (copy), FriendRequestRowContainerModule (copy), InServerUserRowContainerModule (copy)
	return if p1.kind == "suggestedUserPlaceholder" then ReactModule.createElement(SuggestedUserRowPlaceholderModule) elseif p1.source == "friendRequest" then if p1.request == nil then nil else wrapWithImpressionObserver(ReactModule.createElement(FriendRequestRowContainerModule, {
		request = p1.request,
		onConversationActivated = OnConversationActivated
	}), OnRowMounted) else wrapWithImpressionObserver(ReactModule.createElement(InServerUserRowContainerModule, {
		userId = p1.userId,
		onConversationActivated = OnConversationActivated
	}), OnRowMounted)
end