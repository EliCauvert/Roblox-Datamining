-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.6ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatPerf = require(AppChat.Logger):new("AppChatPerf")
local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
local Milestone = TimeToInteractiveTracker.Milestone
local PageGateModule = require(Parent.PageGate)
local FFlagEnablePLTPrefetchCallbacks = PageGateModule.FFlagEnablePLTPrefetchCallbacks
local CryoModule = require(Parent.Cryo)
local _ = require(Parent.SocialCommon)
local AppChatPerfEventInfoModule = require(AppChat.Telemetry.AppChatPerfEventInfo)
local _ = require(AppChat.Contexts.ChatPlacementContext)
local Config = {
	started = false,
	interactive = false,
	interactiveTimestamp = nil,
	eventName = nil
}
local T = {}

local function getTTIState(Key) --[[ Line: 62 | Recovered 9 calls inlined by the compiler ]]
	-- upvalues: T (copy), Config (copy)
	if not T[Key] then
		T[Key] = table.clone(Config)
	end
	return T[Key]
end

local ConversationId = nil
local T1 = {}
local JoinResult = { category = AppChatPerfEventInfoModule.TTI_CATEGORY }
local Callback = nil

local function matchConversation(p1)
	-- upvalues: ConversationId (ref)
	if p1.conversationId and ConversationId and p1.conversationId ~= ConversationId then
		return false, "conversation_id_mismatch"
	else
		return true, nil
	end
end

local MessageReceiveTTI = {
	useBaseName = true,
	noInteractiveState = true,
	getColdStart = function(_): boolean
		return false
	end,
	isContextMatching = matchConversation
}
local Data = {
	ChatLandingTTI = {
		getColdStart = function(p1): boolean
			return p1.coldStart == true
		end,
		isContextMatching = function(_)
			return true, nil
		end
	},
	ChatConversationTTI = {
		getColdStart = function(p1): boolean
			-- upvalues: T1 (copy)
			local ConversationId = p1.conversationId
			local Inverted: boolean = ConversationId ~= nil and not T1[ConversationId]
			
			if ConversationId then
				T1[ConversationId] = true
			end
			return Inverted
		end,
		isContextMatching = matchConversation,
		onStart = function(p1)
			-- upvalues: ConversationId (ref), Callback (ref)
			local ConversationId1 = p1.conversationId
			
			if ConversationId1 ~= nil and ConversationId1 ~= ConversationId then
				ConversationId = ConversationId1
				
				if Callback then
					Callback("ChatConversationTTI")
				end
			end
		end
	},
	MessageSendTTI = MessageReceiveTTI,
	MessageReceiveTTI = MessageReceiveTTI
}

local function buildTTIMetadata(Key, JoinResult1)
	-- upvalues: AppChatPerfEventInfoModule (copy), CryoModule (copy), JoinResult (ref)
	local TTIPage = AppChatPerfEventInfoModule.getTTIPage(Key)
	
	return CryoModule.Dictionary.join(JoinResult, { subcategory = TTIPage, page = TTIPage }, JoinResult1 or {})
end

return {
	setSharedContext = function(p1)
		-- upvalues: JoinResult (ref), CryoModule (copy), AppChatPerf (copy)
		JoinResult = CryoModule.Dictionary.join(JoinResult, p1)
		AppChatPerf:debug("Shared context updated: placement={}, entryPoint={}, hasActiveParty={}", p1.placement or "nil", p1.entryPoint or "nil", p1.hasActiveParty or false)
	end,
	getSharedContext = function()
		-- upvalues: JoinResult (ref)
		return JoinResult
	end,
	setOnConversationSwitch = function(Value)
		-- upvalues: Callback (ref)
		Callback = Value
	end,
	start = function(Key, p1): boolean
		-- upvalues: T (copy), AppChatPerf (copy), Data (copy), AppChatPerfEventInfoModule (copy), JoinResult (ref), TimeToInteractiveTracker (copy), buildTTIMetadata (copy), CryoModule (copy)
		local Entry = T[Key]
		
		if Entry and Entry.started then
			AppChatPerf:debug("TTI Start ignored: {} (reason=already_started, eventName={})", Key, Entry.eventName)
			
			return false
		end
		local Entry1 = Data[Key]
		
		if Entry1.onStart then
			Entry1.onStart(p1)
		end
		local ColdStart = Entry1.getColdStart(p1)
		local TTIBaseName = if Entry1.useBaseName then AppChatPerfEventInfoModule.getTTIBaseName(Key) else AppChatPerfEventInfoModule.buildTTIEventName(Key, JoinResult.placement, ColdStart)
		T[Key] = {
			started = true,
			interactive = false,
			interactiveTimestamp = nil,
			eventName = TTIBaseName
		}
		AppChatPerf:debug("TTI Start: {} (coldStart={}, conversationId={}, entryPoint={})", TTIBaseName, ColdStart, p1.conversationId, p1.entryPoint)
		TimeToInteractiveTracker.trackStart(TTIBaseName)
		TimeToInteractiveTracker.updateMetadata(TTIBaseName, buildTTIMetadata(Key, CryoModule.Dictionary.join(p1, { coldStart = ColdStart })))
		
		return true
	end,
	finish = function(p1, p2): boolean
		-- upvalues: Data (copy), T (copy), Config (copy), AppChatPerf (copy), TimeToInteractiveTracker (copy), buildTTIMetadata (copy), Milestone (copy), FFlagEnablePLTPrefetchCallbacks (copy), PageGateModule (copy), getTTIState (copy)
		local Entry = Data[p1]
		local TTIState = getTTIState(p1)
		
		if not TTIState.started then
			AppChatPerf:debug("TTI End ignored: {} (reason=not_started)", p1)
			
			return false
		end
		local IsContextMatching, IsContextMatching2 = Entry.isContextMatching(p2)
		
		if not IsContextMatching then
			AppChatPerf:debug("TTI End ignored: {} (reason={})", p1, IsContextMatching2 or "unknown")
			
			return false
		end
		local EventName = TTIState.eventName
		
		if EventName == nil then
			AppChatPerf:debug("TTI End ignored: {} (reason=missing_event_name)", p1)
			
			return false
		end
		AppChatPerf:debug("TTI End: {} (numElementsRendered={})", EventName, p2.numElementsRendered)
		TimeToInteractiveTracker.updateMetadata(EventName, buildTTIMetadata(p1, p2))
		
		if TimeToInteractiveTracker.trackMilestone then
			TimeToInteractiveTracker.trackMilestone(EventName, Milestone.SurfaceReady)
		end
		if FFlagEnablePLTPrefetchCallbacks and p1 == "ChatLandingTTI" then
			PageGateModule.signal(PageGateModule.Page.Party, PageGateModule.Milestone.SurfaceReady)
		end
		TimeToInteractiveTracker.trackEnd(EventName)
		TTIState.started = false
		
		if not Entry.noInteractiveState then
			TTIState.interactive = true
			TTIState.interactiveTimestamp = os.clock()
		end
		TTIState.eventName = nil
		
		return true
	end,
	cancel = function(p1, _): boolean
		-- upvalues: T (copy), Config (copy), AppChatPerf (copy), TimeToInteractiveTracker (copy), getTTIState (copy)
		local TTIState = getTTIState(p1)
		
		if not TTIState.started then
			AppChatPerf:debug("TTI Cancel ignored: {} (reason=not_started)", p1)
			
			return false
		end
		local EventName = TTIState.eventName
		
		if EventName == nil then
			AppChatPerf:debug("TTI Cancel ignored: {} (reason=missing_event_name)", p1)
			
			return false
		else
			AppChatPerf:debug("TTI Cancel: {}", EventName)
			TimeToInteractiveTracker.resetEvent(EventName)
			TTIState.started = false
			TTIState.interactive = false
			TTIState.interactiveTimestamp = nil
			TTIState.eventName = nil
			
			return true
		end
	end,
	isActive = function(p1, p2)
		-- upvalues: Data (copy), T (copy), Config (copy), getTTIState (copy)
		local Entry = Data[p1]
		return if getTTIState(p1).started then Entry.isContextMatching(p2) else false
	end,
	trackMilestone = function(EventName, SurfaceReady, p1): boolean
		-- upvalues: TimeToInteractiveTracker (copy), Data (copy), T (copy), Config (copy), AppChatPerf (copy), getTTIState (copy)
		if not TimeToInteractiveTracker.trackMilestone then
			return false
		end
		local Entry = Data[EventName]
		local TTIState = getTTIState(EventName)
		
		if not TTIState.started or not TTIState.eventName then
			return false
		elseif Entry.isContextMatching(p1) then
			AppChatPerf:debug("TTI Milestone: {} -> {}", TTIState.eventName, SurfaceReady)
			TimeToInteractiveTracker.trackMilestone(TTIState.eventName, SurfaceReady)
			
			return true
		else
			return false
		end
	end,
	trackSubphase = function(EventName, p1, p2, p3): boolean
		-- upvalues: TimeToInteractiveTracker (copy), Data (copy), T (copy), Config (copy), AppChatPerf (copy), getTTIState (copy)
		if not TimeToInteractiveTracker.trackSubphase then
			return false
		end
		local Entry = Data[EventName]
		local TTIState = getTTIState(EventName)
		
		if not TTIState.started or not TTIState.eventName then
			return false
		elseif Entry.isContextMatching(p3) then
			AppChatPerf:debug("TTI Subphase: {} -> {}.{}", TTIState.eventName, p1, p2)
			TimeToInteractiveTracker.trackSubphase(TTIState.eventName, p1, p2)
			
			return true
		else
			return false
		end
	end,
	trackRequest = function(EventName, p1, p2, p3): boolean
		-- upvalues: TimeToInteractiveTracker (copy), Data (copy), T (copy), Config (copy), AppChatPerf (copy), getTTIState (copy)
		if not TimeToInteractiveTracker.trackRequest then
			return false
		end
		local Entry = Data[EventName]
		local TTIState = getTTIState(EventName)
		
		if not TTIState.started or not TTIState.eventName then
			return false
		elseif Entry.isContextMatching(p3) then
			AppChatPerf:debug("TTI Request: {} -> {}.{}", TTIState.eventName, p1, p2)
			TimeToInteractiveTracker.trackRequest(TTIState.eventName, p1, p2)
			
			return true
		else
			return false
		end
	end,
	getEventName = function(p1)
		-- upvalues: T (copy), Config (copy), getTTIState (copy)
		local TTIState = getTTIState(p1)
		
		return if TTIState.started then TTIState.eventName else nil
	end,
	Milestone = Milestone,
	Hooks = TimeToInteractiveTracker.Hooks,
	isInteractive = function(p1)
		-- upvalues: T (copy), Config (copy), getTTIState (copy)
		return getTTIState(p1).interactive
	end,
	getInteractiveTimestamp = function(p1)
		-- upvalues: T (copy), Config (copy), getTTIState (copy)
		return getTTIState(p1).interactiveTimestamp
	end
}