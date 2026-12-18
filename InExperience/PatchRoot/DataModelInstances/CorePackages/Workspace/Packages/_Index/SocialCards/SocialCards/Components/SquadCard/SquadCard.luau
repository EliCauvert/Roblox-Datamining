local SocialCards = script:FindFirstAncestor("SocialCards")
local Parent = SocialCards.Parent
local CryoModule = require(Parent.Cryo)
local FoundationModule = require(Parent.Foundation)
local HttpModule = require(Parent.Http)
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local ReactModule = require(Parent.React)
local SquadExternalContractProviderModule = require(Parent.SquadsCore.SquadExternalContractProvider)
local UseCurrentSquadSelectorFunction = require(Parent.RoduxSquads).Hooks.useCurrentSquadSelector
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local UseNavigationFocusFunction = require(Parent.Navigation).useNavigationFocus
local NetworkingSquads = require(Parent.SquadsCore.Http).NetworkingSquads
local SquadExternalContractContext = SquadExternalContractProviderModule.SquadExternalContractContext
local SquadViewFlags = SquadExternalContractProviderModule.SquadViewFlags
local ClearIntervalFunction = LuauPolyfillModule.clearInterval
local SetIntervalFunction = LuauPolyfillModule.setInterval
local PartyStatesInChatModule = require(Parent.Squads.PartyStatesInChat)
local ConstantsModule = require(SocialCards.Components.SquadCard.Constants)
local IsOneToOnePartyModule = require(SocialCards.Components.SquadCard.isOneToOneParty)
local PartyEndedCardModule = require(SocialCards.Components.SquadCard.PartyEndedCard)
local PartyLiveCardModule = require(SocialCards.Components.SquadCard.PartyLiveCard)
local SquadStartedCardModule = require(SocialCards.Components.SquadCard.SquadStartedCard)
local SquadEndedCardModule = require(SocialCards.Components.SquadCard.SquadEndedCard)

return function(p1)
	-- upvalues: UseDispatchFunction (copy), UseLocalUserIdFunction (copy), ReactModule (copy), SquadExternalContractContext (copy), UseCurrentSquadSelectorFunction (copy), CryoModule (copy), UseNavigationFocusFunction (copy), PartyStatesInChatModule (copy), SquadViewFlags (copy), NetworkingSquads (copy), HttpModule (copy), SetIntervalFunction (copy), ClearIntervalFunction (copy), IsOneToOnePartyModule (copy), PartyLiveCardModule (copy), SquadStartedCardModule (copy), PartyEndedCardModule (copy), SquadEndedCardModule (copy), FoundationModule (copy), ConstantsModule (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseLocalUserIdResult = UseLocalUserIdFunction()
	local UseContextResult = ReactModule.useContext(SquadExternalContractContext)
	local UseCurrentSquadSelectorResult = UseCurrentSquadSelectorFunction()
	local IsSquadIdMatch: boolean = if UseCurrentSquadSelectorResult then UseCurrentSquadSelectorResult.squadId == p1.group_up_id else false
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: IsSquadIdMatch (copy), UseCurrentSquadSelectorResult (copy), CryoModule (upval), UseLocalUserIdResult (copy)
		if not IsSquadIdMatch then
			return CryoModule.List.filter(p2, function(p3): boolean
				-- upvalues: UseLocalUserIdResult (upval)
				return tostring(p3) ~= UseLocalUserIdResult
			end)
		end
		local List = {}
		
		for _, member in ipairs(UseCurrentSquadSelectorResult.members) do
			table.insert(List, member.userId)
		end
		return List
	end, {
		IsSquadIdMatch,
		UseCurrentSquadSelectorResult,
		UseLocalUserIdResult
	})
	local UseStateResult, UseStateResult2 = ReactModule.useState(p1.is_alive)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(UseResult(p1.participant_user_ids))
	local UseNavigationFocusResult = UseNavigationFocusFunction()
	local UseNavigationFocusResult1 = IsSquadIdMatch and UseNavigationFocusResult
	local UseLogExposureResult = if PartyStatesInChatModule.FFlagPartyStatesInChatIxpEnabled then PartyStatesInChatModule.useLogExposure(UseNavigationFocusResult) else nil
	ReactModule.useEffect(function()
		-- upvalues: UseNavigationFocusResult1 (copy), UseContextResult (copy), SquadViewFlags (upval)
		if UseNavigationFocusResult1 then
			UseContextResult.updateSquadViewFlags(SquadViewFlags.SquadSystemMessage, true)
		end
		return function()
			-- upvalues: UseNavigationFocusResult1 (upval), UseContextResult (upval), SquadViewFlags (upval)
			if UseNavigationFocusResult1 then
				UseContextResult.updateSquadViewFlags(SquadViewFlags.SquadSystemMessage, false)
			end
		end
	end, {
		UseContextResult.updateSquadViewFlags,
		UseNavigationFocusResult1
	})
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2_1 (copy), UseResult (copy), p1 (copy)
		UseStateResult2_1(UseResult(p1.participant_user_ids))
	end, { UseStateResult2_1, p1.participant_user_ids, UseResult })
	local UseResult1 = ReactModule.useCallback(function(SquadId)
		-- upvalues: UseDispatchResult (copy), NetworkingSquads (upval), UseStateResult2_1 (copy), HttpModule (upval), UseStateResult2 (copy)
		UseDispatchResult(NetworkingSquads.GetSquadFromSquadId.API({ squadId = SquadId })):andThen(function(Result)
			-- upvalues: UseStateResult2_1 (upval)
			if Result and Result.responseBody and Result.responseBody.groupUp and Result.responseBody.groupUp.members then
				local List = {}
				
				for _, member in ipairs(Result.responseBody.groupUp.members) do
					table.insert(List, member.userId)
				end
				UseStateResult2_1(List)
			end
		end):catch(function(Err)
			-- upvalues: HttpModule (upval), UseStateResult2 (upval)
			if Err.StatusCode == HttpModule.StatusCodes.NOT_FOUND then
				UseStateResult2(false)
				
				return
			else
				warn("Unsupported error type")
			end
		end)
	end, { UseDispatchResult })
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), IsSquadIdMatch (copy), SetIntervalFunction (upval), UseResult1 (copy), p1 (copy), ClearIntervalFunction (upval)
		local SetIntervalResult = if UseStateResult and not IsSquadIdMatch then SetIntervalFunction(function()
			-- upvalues: UseResult1 (upval), p1 (upval)
			UseResult1(p1.group_up_id)
		end, 10000) else nil
		
		return function()
			-- upvalues: SetIntervalResult (ref), ClearIntervalFunction (upval)
			if SetIntervalResult then
				ClearIntervalFunction(SetIntervalResult)
			end
		end
	end, {
		UseResult1,
		UseStateResult,
		IsSquadIdMatch,
		p1.group_up_id
	})
	local FFlagPartyStatesInChat = PartyStatesInChatModule.FFlagPartyStatesInChat
	local IsOneToOnePartyModule1 = if FFlagPartyStatesInChat then IsOneToOnePartyModule(UseStateResult1, UseLocalUserIdResult, p1.otherParticipantIds) else false
	local UseMemoResult = if PartyStatesInChatModule.FFlagPartyStatesInChatIxpEnabled then ReactModule.useMemo(function()
		-- upvalues: UseStateResult (copy), PartyStatesInChatModule (upval), IsSquadIdMatch (copy)
		return if UseStateResult then PartyStatesInChatModule.buildAnalyticsInfo(if IsSquadIdMatch then "live_in" else "live_not_in", "card") else PartyStatesInChatModule.buildAnalyticsInfo("ended", "card", "ended")
	end, { UseStateResult, IsSquadIdMatch }) else nil
	
	if PartyStatesInChatModule.FFlagPartyStatesInChatIxpEnabled then
		PartyStatesInChatModule.useLogImpression(UseContextResult.fireSquadAnalytics, p1.conversation_id, if FFlagPartyStatesInChat and UseStateResult then nil else UseMemoResult, p1.group_up_id, UseLogExposureResult, UseNavigationFocusResult)
	end
	return ReactModule.createElement(FoundationModule.View, {
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.new(0, ConstantsModule.CARD_WIDTH, 0, 0),
		ref = UseLogExposureResult
	}, (ReactModule.useMemo(function()
		-- upvalues: UseStateResult (copy), FFlagPartyStatesInChat (copy), ReactModule (upval), PartyLiveCardModule (upval), p1 (copy), UseStateResult1 (copy), IsOneToOnePartyModule1 (copy), UseLocalUserIdResult (copy), PartyStatesInChatModule (upval), IsSquadIdMatch (copy), UseLogExposureResult (copy), UseNavigationFocusResult (copy), SquadStartedCardModule (upval), UseMemoResult (copy), PartyEndedCardModule (upval), SquadEndedCardModule (upval)
		return if UseStateResult and FFlagPartyStatesInChat then ReactModule.createElement(PartyLiveCardModule, {
			conversationId = p1.conversation_id,
			participantUserIds = UseStateResult1,
			isOneToOneParty = IsOneToOnePartyModule1,
			viewerUserId = UseLocalUserIdResult,
			isInParty = if PartyStatesInChatModule.FFlagPartyStatesInChatIxpEnabled then IsSquadIdMatch else false,
			groupUpId = p1.group_up_id,
			squadLocation = p1.moduleLocation,
			impressionRootRef = UseLogExposureResult,
			isScreenFocused = if PartyStatesInChatModule.FFlagPartyStatesInChatIxpEnabled then UseNavigationFocusResult else nil
		}) elseif UseStateResult then ReactModule.createElement(SquadStartedCardModule, {
			conversationId = p1.conversation_id,
			participantUserIds = UseStateResult1,
			squadLocation = p1.moduleLocation,
			analyticsInfo = UseMemoResult
		}) elseif FFlagPartyStatesInChat then ReactModule.createElement(PartyEndedCardModule, {
			participantUserIds = nil,
			conversationId = p1.conversation_id,
			startedByUserId = p1.created_by_user_id,
			squadLocation = p1.moduleLocation,
			analyticsInfo = UseMemoResult
		}) else ReactModule.createElement(SquadEndedCardModule, {
			conversationId = p1.conversation_id,
			squadLocation = p1.moduleLocation,
			analyticsInfo = UseMemoResult
		})
	end, {
		UseMemoResult, UseLogExposureResult, UseStateResult,
		if PartyStatesInChatModule.FFlagPartyStatesInChatIxpEnabled then IsSquadIdMatch else nil,
		if PartyStatesInChatModule.FFlagPartyStatesInChatIxpEnabled then UseNavigationFocusResult else nil,
		IsOneToOnePartyModule1, FFlagPartyStatesInChat, UseLocalUserIdResult,
		UseStateResult1, p1.conversation_id,
		if FFlagPartyStatesInChat then p1.created_by_user_id else nil, p1.group_up_id,
		p1.moduleLocation
	})))
end