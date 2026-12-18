local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local CreateLazyComponentFunction = require(Parent.RoactUtils).Components.createLazyComponent
local GetChatWindowStoreModule = require(AppChat.Stores.GetChatWindowStore)
local GetChatEntryConfigStoreFunction = require(Parent.SocialCommon).Stores.GetChatEntryConfigStore
local PinnedChatsHubModule = require(script.Parent.PinnedChatsHub)
local LazyComponent = CreateLazyComponentFunction(function()
	return require(script.Parent.ChatConversationOverlay)
end)

return ReactModule.memo(function(p1)
	-- upvalues: GetChatWindowStoreModule (copy), SignalsReactModule (copy), GetChatEntryConfigStoreFunction (copy), ReactModule (copy), LazyComponent (copy), PinnedChatsHubModule (copy)
	local ChatWindowStoreModule = GetChatWindowStoreModule()
	local UseSignalStateResult = SignalsReactModule.useSignalState(ChatWindowStoreModule.getWindows)
	local ChatEntryConfigStore = GetChatEntryConfigStoreFunction()
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(ChatEntryConfigStore.getAllowPinChat)
	local UseSignalStateResult2 = SignalsReactModule.useSignalState(ChatEntryConfigStore.getAllowMultiplePinnedChats)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local Count = 0
	
	for _, value in UseSignalStateResult do
		if value.isCollapsed then
			Count += 1
		end
	end
	local IsCountAbove: boolean = UseSignalStateResult1 and (UseSignalStateResult2 and Count > 0)
	ReactModule.useEffect(function()
		-- upvalues: IsCountAbove (copy), UseStateResult2 (copy)
		if not IsCountAbove then
			UseStateResult2(false)
		end
	end, { IsCountAbove })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(function(p2): boolean
			return not p2
		end)
	end, {})
	
	if #UseSignalStateResult == 0 then
		return nil
	end
	local UseSignalStateResult3 = if UseSignalStateResult1 then UseSignalStateResult else { UseSignalStateResult[#UseSignalStateResult] }
	local Elements = {}
	local Count1 = 0
	
	for _, value1 in UseSignalStateResult3 do
		local IsCollapsed = UseSignalStateResult1 and value1.isCollapsed
		local UserId = value1.userId
		local StackIndex = 0
		local Tile = "bubble"
		
		if IsCollapsed then
			StackIndex = Count1
			Count1 += 1
			
			if IsCountAbove then
				Tile = if UseStateResult then "tile" else "hidden"
			end
		end
		Elements[UserId] = ReactModule.createElement(LazyComponent, {
			userId = UserId,
			isCollapsed = IsCollapsed,
			collapsedPresentation = Tile,
			stackIndex = StackIndex,
			onCollapse = function()
				-- upvalues: ChatWindowStoreModule (copy), UserId (copy)
				ChatWindowStoreModule.collapse(UserId)
			end,
			onExpand = function()
				-- upvalues: ChatWindowStoreModule (copy), UserId (copy), UseStateResult2 (copy)
				ChatWindowStoreModule.expand(UserId)
				UseStateResult2(false)
			end,
			onClose = function()
				-- upvalues: ChatWindowStoreModule (copy), UserId (copy)
				ChatWindowStoreModule.close(UserId)
			end,
			displayOrder = if IsCollapsed then p1.bubbleDisplayOrder else p1.displayOrder
		})
	end
	Elements.PinnedChatsHub = if IsCountAbove then ReactModule.createElement(PinnedChatsHubModule, {
		isExpanded = UseStateResult,
		onToggle = UseResult,
		displayOrder = p1.bubbleDisplayOrder
	}) else nil
	
	return ReactModule.createElement(ReactModule.Fragment, nil, Elements)
end)