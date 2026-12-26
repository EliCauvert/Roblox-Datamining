-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local EnumScreensModule = require(AppChat.EnumScreens)
local Parent = AppChat.Parent
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local InputHandlersModule = require(Parent.InputHandlers)
local ReactModule = require(Parent.React)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local RoactUtilsModule = require(Parent.RoactUtils)
local SquadExternalContractProviderModule = require(Parent.SquadsCore.SquadExternalContractProvider)
local MutedErrorFunction = require(Parent.Loggers).mutedError
local FocusNavigationEventNameEnum = FocusNavigationUtilsModule.FocusNavigationEventNameEnum
local GetFirstFocusableDescendantFunction = FocusNavigationUtilsModule.getFirstFocusableDescendant
local FlushPendingActivationOnFocusFunction = FocusNavigationUtilsModule.flushPendingActivationOnFocus
local FFlagAppChatConsoleFocusFixesModule = require(AppChat.Flags.FFlagAppChatConsoleFocusFixes)
local FFlagAppChatDebounceConversationFocusActivationModule = require(AppChat.Flags.FFlagAppChatDebounceConversationFocusActivation)
local SquadExternalContractContext = SquadExternalContractProviderModule.SquadExternalContractContext
local SquadPromptType = require(Parent.SquadsCore.Enums).SquadPromptType
local LeaveSquadFunction = require(Parent.SquadsCore.Thunks).leaveSquad
local UseCurrentSquadParentChannelIdFunction = require(Parent.SquadsCore.Hooks).useCurrentSquadParentChannelId
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local Map = {
	[Enum.KeyCode.ButtonX] = FocusNavigationEventNameEnum.SquadJoin,
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

return function(p1)
	-- upvalues: UseDispatchFunction (copy), ReactModule (copy), ReactFocusNavigationModule (copy), SquadExternalContractContext (copy), UseCurrentSquadParentChannelIdFunction (copy), FFlagAppChatConsoleFocusFixesModule (copy), GetFirstFocusableDescendantFunction (copy), EnumScreensModule (copy), LeaveSquadFunction (copy), SquadPromptType (copy), FFlagAppChatDebounceConversationFocusActivationModule (copy), FlushPendingActivationOnFocusFunction (copy), MutedErrorFunction (copy), FocusNavigationEventNameEnum (copy), InputHandlersModule (copy), Map (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseContextResult = ReactModule.useContext(ReactFocusNavigationModule.FocusNavigationContext)
	local UseContextResult1 = ReactModule.useContext(SquadExternalContractContext)
	local UseCurrentSquadParentChannelIdResult = UseCurrentSquadParentChannelIdFunction()
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: p1 (copy), UseContextResult (copy), FFlagAppChatConsoleFocusFixesModule (upval), GetFirstFocusableDescendantFunction (upval)
		local ConversationStackNavigatorChildNavigation = p1.navigation.getChildNavigation("ConversationStackNavigator")
		
		if UseContextResult and ConversationStackNavigatorChildNavigation and ConversationStackNavigatorChildNavigation.state.index == 1 then
			local Value = UseContextResult.focusedGuiObject:getValue()
			
			if Value ~= nil and Value:IsDescendantOf(p1.rightContainerRef.current) then
				if FFlagAppChatConsoleFocusFixesModule and p1.conversationPanelRef.current and Value:IsDescendantOf(p1.conversationPanelRef.current) and p1.conversationTopBarRef.current then
					local FirstFocusableDescendant = GetFirstFocusableDescendantFunction(p1.conversationTopBarRef.current)
					
					if FirstFocusableDescendant then
						UseContextResult:focusGuiObject(FirstFocusableDescendant, true)
						p2:cancel()
						
						return
					end
				end
				UseContextResult:focusGuiObject(p1.leftContainerRef.current, true)
				p2:cancel()
			end
		end
	end, {
		p1.navigation, p1.leftContainerRef, p1.rightContainerRef,
		p1.conversationTopBarRef, p1.conversationPanelRef, UseContextResult
	})
	local UseResult1 = ReactModule.useCallback(function(p2)
		-- upvalues: UseCurrentSquadParentChannelIdResult (copy), p1 (copy), EnumScreensModule (upval), UseDispatchResult (copy), LeaveSquadFunction (upval), SquadPromptType (upval), UseContextResult1 (copy), FFlagAppChatDebounceConversationFocusActivationModule (upval), FlushPendingActivationOnFocusFunction (upval), MutedErrorFunction (upval)
		local function joinConversationSquad(ConversationId)
			-- upvalues: UseCurrentSquadParentChannelIdResult (upval), p1 (upval), EnumScreensModule (upval), UseDispatchResult (upval), LeaveSquadFunction (upval), SquadPromptType (upval), UseContextResult1 (upval)
			if UseCurrentSquadParentChannelIdResult == nil or UseCurrentSquadParentChannelIdResult == ConversationId then
				p1.navigation.navigate(EnumScreensModule.SquadLobby, { conversationId = ConversationId })
			else
				UseDispatchResult(LeaveSquadFunction(SquadPromptType.JoinAnotherSquad, UseContextResult1.setSquadPrompt, function()
					-- upvalues: p1 (upval), EnumScreensModule (upval), ConversationId (copy)
					p1.navigation.navigate(EnumScreensModule.SquadLobby, { conversationId = ConversationId })
				end, UseContextResult1.squadLocation, true))
			end
		end
		
		local ConversationStackNavigatorChildNavigation = p1.navigation.getChildNavigation("ConversationStackNavigator")
		
		if ConversationStackNavigatorChildNavigation and ConversationStackNavigatorChildNavigation.state.index == 1 then
			if FFlagAppChatDebounceConversationFocusActivationModule then
				local FlushPendingActivationOnFocusResult = FlushPendingActivationOnFocusFunction()
				
				if FlushPendingActivationOnFocusResult ~= nil then
					joinConversationSquad(FlushPendingActivationOnFocusResult)
					p2:cancel()
					
					return
				end
			end
			local Route = ConversationStackNavigatorChildNavigation.state.routes[1]
			
			if Route.routeName == EnumScreensModule.ChatConversation and Route.params then
				local ConversationId = Route.params.conversationId
				
				if ConversationId then
					joinConversationSquad(ConversationId)
					p2:cancel()
				else
					MutedErrorFunction("ConversationStackNavigationFocusListener: Missing conversationId for ChatConversation.")
				end
			else
				MutedErrorFunction("ConversationStackNavigationFocusListener: Found" .. tostring(Route.routeName) .. " at root.")
			end
		end
	end, {
		UseCurrentSquadParentChannelIdResult,
		UseDispatchResult,
		p1.navigation,
		UseContextResult1.setSquadPrompt,
		UseContextResult1.squadLocation
	})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: FocusNavigationEventNameEnum (upval), InputHandlersModule (upval), UseResult (copy), UseResult1 (copy)
		return {
			[FocusNavigationEventNameEnum.NavigateBack] = { handler = InputHandlersModule.onRelease(UseResult) },
			[FocusNavigationEventNameEnum.SquadJoin] = { handler = InputHandlersModule.onRelease(UseResult1) }
		}
	end, { UseResult, UseResult1 })
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 1, 0),
		ref = ReactFocusNavigationModule.useEventHandlerMap(UseMemoResult, (ReactFocusNavigationModule.useEventMap(Map)))
	}, p1.children)
end