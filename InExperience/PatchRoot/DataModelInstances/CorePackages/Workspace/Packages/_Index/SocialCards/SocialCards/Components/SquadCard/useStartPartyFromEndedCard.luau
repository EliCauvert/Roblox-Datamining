local Parent = script:FindFirstAncestor("SocialCards").Parent
local ReactModule = require(Parent.React)
local PartyStatesInChatModule = require(Parent.Squads.PartyStatesInChat)
local UseCurrentSquadIdFunction = require(Parent.SquadsCore.Hooks).useCurrentSquadId
local UseCurrentSquadParentChannelIdFunction = require(Parent.SquadsCore.Hooks).useCurrentSquadParentChannelId
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local LeaveSquadFunction = require(Parent.SquadsCore.Thunks).leaveSquad
local SquadButtonClickIntentionEnum = require(Parent.Squads.Enums).SquadButtonClickIntentionEnum
local SquadButtonSourceEnum = require(Parent.Squads.Enums).SquadButtonSourceEnum
local EventNamesModule = require(Parent.SquadsCore.EventNames)
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local SquadPromptType = require(Parent.SquadsCore.Enums).SquadPromptType
local FFlagPartyDevAPIToRespectThirdPartySettingsEnabled = require(Parent.SharedFlags).FFlagPartyDevAPIToRespectThirdPartySettingsEnabled
local UseCanAccessPartyModule = require(Parent.Squads.useCanAccessParty)

return function(ConversationId, SquadLocation, p1)
	-- upvalues: UseDispatchFunction (copy), UseNavigationFunction (copy), UseCurrentSquadIdFunction (copy), UseCurrentSquadParentChannelIdFunction (copy), ReactModule (copy), SquadExternalContractContext (copy), UseCanAccessPartyModule (copy), FFlagPartyDevAPIToRespectThirdPartySettingsEnabled (copy), SquadButtonClickIntentionEnum (copy), PartyStatesInChatModule (copy), EventNamesModule (copy), SquadButtonSourceEnum (copy), LeaveSquadFunction (copy), SquadPromptType (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseNavigationResult = UseNavigationFunction()
	local UseCurrentSquadIdResult = UseCurrentSquadIdFunction()
	local UseCurrentSquadParentChannelIdResult = UseCurrentSquadParentChannelIdFunction()
	local UseContextResult = ReactModule.useContext(SquadExternalContractContext)
	local UseParentChannelHasGroupUpResult = UseContextResult.useParentChannelHasGroupUp(ConversationId)
	local UseParentChannelHasSquadAccessResult = UseContextResult.useParentChannelHasSquadAccess(ConversationId)
	local UseParentChannelHasSquadAccessResult1 = UseCanAccessPartyModule() and UseParentChannelHasSquadAccessResult
	local NoFFlagPartyDevAPIToRespectThirdPartySettingsEnabled = not FFlagPartyDevAPIToRespectThirdPartySettingsEnabled or UseContextResult.useIsChatEnabled()
	local IsUseCurrentSquadParentChannelIdResultMatch = UseCurrentSquadParentChannelIdResult == ConversationId
	local View = if IsUseCurrentSquadParentChannelIdResultMatch then SquadButtonClickIntentionEnum.View elseif UseParentChannelHasGroupUpResult then SquadButtonClickIntentionEnum.Join else SquadButtonClickIntentionEnum.Create
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: PartyStatesInChatModule (upval), p1 (copy), UseContextResult (copy), EventNamesModule (upval), ConversationId (copy), SquadButtonSourceEnum (upval), UseCurrentSquadIdResult (copy), SquadLocation (copy), View (copy)
		local v1 = if PartyStatesInChatModule.FFlagPartyStatesInChatIxpEnabled then p1 else nil
		UseContextResult.fireSquadAnalytics(EventNamesModule.EnterSquadButtonPressed, {
			conversationId = ConversationId,
			squadButtonSource = SquadButtonSourceEnum.PartyEndedCard,
			squadId = UseCurrentSquadIdResult,
			squadLocation = SquadLocation,
			userIntention = View,
			partyState = if v1 then v1.partyState else nil,
			cardVariant = if v1 then v1.cardVariant else nil,
			surface = if v1 then v1.surface else nil,
			partyStatesCell = if v1 then v1.partyStatesCell else nil
		})
	end, {
		p1, View, UseCurrentSquadIdResult, ConversationId, SquadLocation,
		UseContextResult.fireSquadAnalytics
	})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseResult (copy), UseCurrentSquadIdResult (copy), ConversationId (copy), UseCurrentSquadParentChannelIdResult (copy), UseDispatchResult (copy), LeaveSquadFunction (upval), SquadPromptType (upval), UseContextResult (copy), UseNavigationResult (copy), FFlagPartyDevAPIToRespectThirdPartySettingsEnabled (upval), NoFFlagPartyDevAPIToRespectThirdPartySettingsEnabled (copy)
		UseResult()
		
		if UseCurrentSquadIdResult and ConversationId ~= UseCurrentSquadParentChannelIdResult then
			UseDispatchResult(LeaveSquadFunction(SquadPromptType.JoinAnotherSquad, UseContextResult.setSquadPrompt, function()
				-- upvalues: UseNavigationResult (upval), ConversationId (upval)
				UseNavigationResult.navigate("SquadLobby", { conversationId = ConversationId })
			end, UseContextResult.squadLocation, not FFlagPartyDevAPIToRespectThirdPartySettingsEnabled or NoFFlagPartyDevAPIToRespectThirdPartySettingsEnabled))
			
			return
		else
			UseNavigationResult.navigate("SquadLobby", { conversationId = ConversationId })
		end
	end, {
		UseResult, UseCurrentSquadIdResult, ConversationId,
		UseCurrentSquadParentChannelIdResult, UseDispatchResult,
		UseContextResult.setSquadPrompt, UseContextResult.squadLocation,
		NoFFlagPartyDevAPIToRespectThirdPartySettingsEnabled, UseNavigationResult
	})
	
	return {
		hasSquadAccess = UseParentChannelHasSquadAccessResult1,
		onActivated = if UseParentChannelHasSquadAccessResult1 then UseResult1 else nil
	}
end