local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local ViewRecyclerModule = require(Parent.ViewRecycler)
local PartyStatesInChat = require(Parent.Squads).PartyStatesInChat
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local GetConversationViewModelStoreModule = require(AppChat.Stores.GetConversationViewModelStore)
local ResolvePartyRowStateModule = require(script.Parent.resolvePartyRowState)
local UseIsChatListFocusedModule = require(script.Parent.useIsChatListFocused)

return function(Callback1, Callback, p1)
	-- upvalues: GetConversationViewModelStoreModule (copy), UseIsChatListFocusedModule (copy), ReactModule (copy), PartyStatesInChat (copy), ResolvePartyRowStateModule (copy), SignalsModule (copy), DashModule (copy), SignalsReactModule (copy), SquadExternalContractContext (copy), ViewRecyclerModule (copy)
	local ConversationViewModelStoreModule = GetConversationViewModelStoreModule(false)
	local UseIsChatListFocusedModuleResult = UseIsChatListFocusedModule()
	local UseResult = ReactModule.useCallback(function(p2, p3)
		-- upvalues: Callback (copy), ConversationViewModelStoreModule (copy), PartyStatesInChat (upval), ResolvePartyRowStateModule (upval)
		if Callback == nil or ConversationViewModelStoreModule.getIsSubtitlePending(p2.id)(p3) then
			return nil
		else
			local CallbackResult = Callback(p2, p3)
			
			return if CallbackResult then PartyStatesInChat.buildAnalyticsInfo(ResolvePartyRowStateModule.getPartyRowAnalyticsState(CallbackResult), "row") else nil
		end
	end, { Callback, ConversationViewModelStoreModule })
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), UseResult (copy), Callback1 (copy), DashModule (upval)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: UseResult (upval), Callback1 (upval)
			return UseResult(Callback1(p2), p2)
		end, DashModule.shallowEqual)
	end, { UseResult, Callback1 })))
	local UseContextResult = ReactModule.useContext(SquadExternalContractContext)
	local FireSquadAnalytics = if UseContextResult then UseContextResult.fireSquadAnalytics else nil
	local UseRecyclingAssignmentResult = ViewRecyclerModule.useRecyclingAssignment()
	ReactModule.useEffect(function()
		-- upvalues: SignalsModule (upval), Callback1 (copy), UseResult (copy), UseIsChatListFocusedModuleResult (copy), UseRecyclingAssignmentResult (copy), PartyStatesInChat (upval), FireSquadAnalytics (copy), p1 (copy)
		local ObserveImpressionResult: (() -> ())? = nil
		
		local function _()
			-- upvalues: ObserveImpressionResult (ref)
			if ObserveImpressionResult then
				ObserveImpressionResult()
				ObserveImpressionResult = nil
			end
		end
		
		local Effect = SignalsModule.createEffect(function(p2)
			-- upvalues: Callback1 (upval), UseResult (upval), ObserveImpressionResult (ref), UseIsChatListFocusedModuleResult (upval), UseRecyclingAssignmentResult (upval), PartyStatesInChat (upval), FireSquadAnalytics (upval), p1 (upval)
			local CallbackResult = Callback1(p2)
			local UseResultResult = UseResult(CallbackResult, p2)
			
			if ObserveImpressionResult then
				ObserveImpressionResult()
				ObserveImpressionResult = nil
			end
			if UseResultResult ~= nil and UseIsChatListFocusedModuleResult and UseRecyclingAssignmentResult(p2) ~= nil then
				ObserveImpressionResult = PartyStatesInChat.observeImpression(FireSquadAnalytics, CallbackResult.id, function()
					-- upvalues: UseResultResult (copy)
					return UseResultResult
				end, nil, p1.current)
			end
		end)
		
		return function()
			-- upvalues: ObserveImpressionResult (ref), Effect (copy)
			if ObserveImpressionResult then
				ObserveImpressionResult()
				ObserveImpressionResult = nil
			end
			Effect()
		end
	end, {
		Callback1, UseResult, FireSquadAnalytics, UseIsChatListFocusedModuleResult,
		UseRecyclingAssignmentResult, UseSignalStateResult, p1
	})
	
	return UseSignalStateResult, UseIsChatListFocusedModuleResult
end