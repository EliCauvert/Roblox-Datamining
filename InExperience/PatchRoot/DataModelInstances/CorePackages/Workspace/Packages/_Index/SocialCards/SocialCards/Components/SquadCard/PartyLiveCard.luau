local Parent = script:FindFirstAncestor("SocialCards").Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local ReactModule = require(Parent.React)
local PartyStatesInChatModule = require(Parent.Squads.PartyStatesInChat)
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local PartyGameCardModule = require(script.Parent.PartyGameCard)
local PartyNoGameCardModule = require(script.Parent.PartyNoGameCard)
local UsePartyGameModule = require(script.Parent.usePartyGame)
local ClearTimeoutFunction = LuauPolyfillModule.clearTimeout
local SetTimeoutFunction = LuauPolyfillModule.setTimeout
local PartyGameCardImpressionMaxWaitMs = game:DefineFastInt("PartyGameCardImpressionMaxWaitMs", 2000)

return function(p1)
	-- upvalues: UsePartyGameModule (copy), PartyStatesInChatModule (copy), ReactModule (copy), SetTimeoutFunction (copy), PartyGameCardImpressionMaxWaitMs (copy), ClearTimeoutFunction (copy), SquadExternalContractContext (copy), PartyGameCardModule (copy), PartyNoGameCardModule (copy)
	local UsePartyGameModuleResult, UsePartyGameModuleResult2 = UsePartyGameModule(p1.participantUserIds, p1.isOneToOneParty, p1.viewerUserId)
	local UseMemoResult = if PartyStatesInChatModule.FFlagPartyStatesInChatIxpEnabled then ReactModule.useMemo(function()
		-- upvalues: PartyStatesInChatModule (upval), p1 (copy), UsePartyGameModuleResult (copy)
		return PartyStatesInChatModule.buildAnalyticsInfo(if p1.isInParty then "live_in" else "live_not_in", "card", if UsePartyGameModuleResult.kind == "game" then "game" else "no_game")
	end, { p1.isInParty, UsePartyGameModuleResult.kind }) else nil
	local LogPendingImpression = nil
	
	if PartyStatesInChatModule.FFlagPartyStatesInChatIxpEnabled then
		local UseStateResult, UseStateResult2 = ReactModule.useState(false)
		ReactModule.useEffect(function()
			-- upvalues: UsePartyGameModuleResult2 (copy), UseStateResult (copy), SetTimeoutFunction (upval), UseStateResult2 (copy), PartyGameCardImpressionMaxWaitMs (upval), ClearTimeoutFunction (upval)
			local v1: (() -> ())? = nil
			
			if not UsePartyGameModuleResult2 and not UseStateResult then
				local SetTimeoutResult = SetTimeoutFunction(function()
					-- upvalues: UseStateResult2 (upval)
					UseStateResult2(true)
				end, PartyGameCardImpressionMaxWaitMs)
				
				v1 = function()
					-- upvalues: ClearTimeoutFunction (upval), SetTimeoutResult (copy)
					ClearTimeoutFunction(SetTimeoutResult)
				end
			end
			return v1
		end, { UsePartyGameModuleResult2, UseStateResult })
		local UsePartyGameModuleResult2_1 = UsePartyGameModuleResult2 or UseStateResult
		local UseContextResult = ReactModule.useContext(SquadExternalContractContext)
		PartyStatesInChatModule.useLogImpression(if UseContextResult then UseContextResult.fireSquadAnalytics else nil, p1.conversationId, if UsePartyGameModuleResult2_1 then UseMemoResult else nil, p1.groupUpId, p1.impressionRootRef, p1.isScreenFocused)
		local FireSquadAnalytics = if UseContextResult then UseContextResult.fireSquadAnalytics else nil
		local ConversationId = p1.conversationId
		local GroupUpId = p1.groupUpId
		LogPendingImpression = ReactModule.useCallback(function()
			-- upvalues: UseMemoResult (copy), PartyStatesInChatModule (upval), FireSquadAnalytics (copy), ConversationId (copy), GroupUpId (copy)
			if UseMemoResult then
				PartyStatesInChatModule.logImpression(FireSquadAnalytics, ConversationId, UseMemoResult, GroupUpId)
			end
		end, {
			FireSquadAnalytics,
			ConversationId,
			UseMemoResult,
			GroupUpId
		})
	end
	return if UsePartyGameModuleResult.kind == "game" then ReactModule.createElement(PartyGameCardModule, {
		conversationId = p1.conversationId,
		gameName = UsePartyGameModuleResult.gameName,
		universeId = UsePartyGameModuleResult.universeId,
		playingUserIds = UsePartyGameModuleResult.playingUserIds,
		squadLocation = p1.squadLocation,
		analyticsInfo = UseMemoResult,
		logPendingImpression = LogPendingImpression
	}) else ReactModule.createElement(PartyNoGameCardModule, {
		conversationId = p1.conversationId,
		participantUserIds = p1.participantUserIds,
		squadLocation = p1.squadLocation,
		analyticsInfo = UseMemoResult,
		logPendingImpression = LogPendingImpression
	})
end