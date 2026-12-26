-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.9ms ]]

local Parent = script:FindFirstAncestor("ProgressLoading").Parent
local FFlagTTIEventStreamPlaySessionContext = require(Parent.SharedFlags).FFlagTTIEventStreamPlaySessionContext
local RbxAnalyticsService = if FFlagTTIEventStreamPlaySessionContext and game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId") then game:GetService("RbxAnalyticsService") else nil
local ConstantsModule = require(script.Parent.Constants)
local _ = require(script.Parent.Types)
local LoadingMilestoneTelemetryModule = require(script.Parent.LoadingMilestoneTelemetry)
local LoadingMilestoneTrackerModule = require(script.Parent.LoadingMilestoneTracker)
local TryMilestoneOperationModule = require(script.Parent.tryMilestoneOperation)
local AbortReason = ConstantsModule.AbortReason
local Outcome = ConstantsModule.Outcome
local Milestone = ConstantsModule.Milestone
local v1 = nil

local function getTreatmentSubcategory(p1): string --[[ Line: 29 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ConstantsModule (copy)
	return (if p1.host == ConstantsModule.Host.DeferredJoin then "DeferredJoin_" else "") .. (if p1.reducedMotion then "ReducedMotion_" else "") .. (if p1.holdEnabled then "HoldOn" else "HoldOff")
end

local function readPlaySessionContext(p1)
	-- upvalues: ConstantsModule (copy), RbxAnalyticsService (copy), TryMilestoneOperationModule (copy)
	if p1.host == ConstantsModule.Host.DeferredJoin then
		local DestinationUniverseId: number = p1.destinationUniverseId
		
		return {
			universeId = if DestinationUniverseId and DestinationUniverseId > 0 then DestinationUniverseId else nil
		}
	end
	local PlaySessionId = nil
	
	if RbxAnalyticsService then
		TryMilestoneOperationModule(function()
			-- upvalues: PlaySessionId (ref), RbxAnalyticsService (upval)
			PlaySessionId = RbxAnalyticsService:GetPlaySessionId()
		end)
	end
	return {
		playSessionId = if PlaySessionId == "" then nil else PlaySessionId,
		universeId = if game.GameId > 0 then game.GameId else nil
	}
end

return {
	start = function(p1)
		-- upvalues: v1 (ref), AbortReason (copy), ConstantsModule (copy), LoadingMilestoneTrackerModule (copy), LoadingMilestoneTelemetryModule (copy), Outcome (copy), Milestone (copy), FFlagTTIEventStreamPlaySessionContext (copy), readPlaySessionContext (copy), TryMilestoneOperationModule (copy), Parent (copy), getTreatmentSubcategory (copy)
		if v1 then
			v1.abort(AbortReason.Replaced)
		end
		local v2 = nil
		local v3 = nil
		local NormalReady = nil
		local T = {}
		local TreatmentSubcategory: string = getTreatmentSubcategory(p1)
		local Page = p1.page
		local MilestoneSessionMetadata = {
			category = ConstantsModule.CATEGORY,
			page = Page,
			subcategory = TreatmentSubcategory
		}
		
		local function discard()
			-- upvalues: v2 (ref), LoadingMilestoneTrackerModule (upval)
			local v4 = v2
			v2 = nil
			
			if v4 then
				return LoadingMilestoneTrackerModule.discardMilestoneTracker(v4)
			else
				return true
			end
		end
		
		local function reportOutcome(InstrumentationError) --[[ Line: 79 | Recovered 6 calls inlined by the compiler ]]
			-- upvalues: LoadingMilestoneTelemetryModule (upval), MilestoneSessionMetadata (ref)
			LoadingMilestoneTelemetryModule.countMilestonesOutcome(MilestoneSessionMetadata, InstrumentationError)
		end
		
		local function record(Text, Text1)
			-- upvalues: v1 (upval), v3 (ref), T (copy), v2 (ref), LoadingMilestoneTrackerModule (upval), Outcome (upval), LoadingMilestoneTelemetryModule (upval), MilestoneSessionMetadata (ref), reportOutcome (copy)
			local Text2 = if Text1 then Text .. "/" .. Text1 else Text
			
			if v1 ~= v3 or T[Text2] then return end
			T[Text2] = true
			local v4 = v2
			
			if v4 and not LoadingMilestoneTrackerModule.recordMilestone(v4, Text, Text1) then
				v1 = nil
				local v5 = v2
				v2 = nil
				
				if v5 then
					local _ = LoadingMilestoneTrackerModule.discardMilestoneTracker(v5)
				end
				reportOutcome(Outcome.InstrumentationError)
			end
		end
		
		v3 = {
			dismissRequested = function(Text)
				-- upvalues: v1 (upval), v3 (ref), NormalReady (ref), Milestone (upval), T (copy), v2 (ref), LoadingMilestoneTrackerModule (upval), Outcome (upval), LoadingMilestoneTelemetryModule (upval), MilestoneSessionMetadata (ref), reportOutcome (copy)
				if v1 == v3 then
					NormalReady = NormalReady or Text
				end
				local DismissRequested = Milestone.DismissRequested
				local Text1 = if Text then DismissRequested .. "/" .. Text else DismissRequested
				
				if v1 == v3 then
					if T[Text1] then return end
					T[Text1] = true
					local v4 = v2
					
					if v4 and not LoadingMilestoneTrackerModule.recordMilestone(v4, DismissRequested, Text) then
						v1 = nil
						local v5 = v2
						v2 = nil
						
						if v5 then
							local _ = LoadingMilestoneTrackerModule.discardMilestoneTracker(v5)
						end
						reportOutcome(Outcome.InstrumentationError)
					end
				end
			end,
			contentVisible = function(Text)
				-- upvalues: T (copy), Milestone (upval), v1 (upval), v3 (ref), v2 (ref), LoadingMilestoneTrackerModule (upval), Outcome (upval), LoadingMilestoneTelemetryModule (upval), MilestoneSessionMetadata (ref), reportOutcome (copy)
				if not T[Milestone.ScreenVisible] or T[Milestone.DismissStarted] then return end
				local ContentVisible = Milestone.ContentVisible
				local Text1 = if Text then ContentVisible .. "/" .. Text else ContentVisible
				
				if v1 == v3 then
					if T[Text1] then return end
					T[Text1] = true
					local v4 = v2
					
					if v4 and not LoadingMilestoneTrackerModule.recordMilestone(v4, ContentVisible, Text) then
						v1 = nil
						local v5 = v2
						v2 = nil
						
						if v5 then
							local _ = LoadingMilestoneTrackerModule.discardMilestoneTracker(v5)
						end
						reportOutcome(Outcome.InstrumentationError)
					end
				end
			end,
			record = function(Key)
				-- upvalues: v1 (upval), v3 (ref), T (copy), v2 (ref), LoadingMilestoneTrackerModule (upval), Outcome (upval), LoadingMilestoneTelemetryModule (upval), MilestoneSessionMetadata (ref), reportOutcome (copy)
				if v1 == v3 then
					if T[Key] then return end
					T[Key] = true
					local v4 = v2
					
					if v4 and not LoadingMilestoneTrackerModule.recordMilestone(v4, Key, nil) then
						v1 = nil
						local v5 = v2
						v2 = nil
						
						if v5 then
							local _ = LoadingMilestoneTrackerModule.discardMilestoneTracker(v5)
						end
						reportOutcome(Outcome.InstrumentationError)
					end
				end
			end,
			complete = function()
				-- upvalues: v1 (upval), v3 (ref), Outcome (upval), v2 (ref), FFlagTTIEventStreamPlaySessionContext (upval), readPlaySessionContext (upval), p1 (copy), LoadingMilestoneTrackerModule (upval), NormalReady (ref), T (copy), Milestone (upval), TreatmentSubcategory (copy), ConstantsModule (upval), LoadingMilestoneTelemetryModule (upval), MilestoneSessionMetadata (ref), reportOutcome (copy)
				if v1 ~= v3 then return end
				v1 = nil
				local Completed = Outcome.Completed
				local v4 = v2
				
				if v4 then
					local PlaySessionContext = if FFlagTTIEventStreamPlaySessionContext then readPlaySessionContext(p1) else nil
					local CompleteMilestoneTrackerResult, CompleteMilestoneTrackerResult2, CompleteMilestoneTrackerResult3 = LoadingMilestoneTrackerModule.completeMilestoneTracker(v4, NormalReady ~= nil and T[Milestone.DismissStarted] == true, NormalReady, TreatmentSubcategory == "HoldOn" and NormalReady == ConstantsModule.DismissSource.NormalReady, PlaySessionContext)
					
					if CompleteMilestoneTrackerResult and CompleteMilestoneTrackerResult2 ~= nil and NormalReady then
						CompleteMilestoneTrackerResult = LoadingMilestoneTelemetryModule.reportAddedWait(MilestoneSessionMetadata, CompleteMilestoneTrackerResult2, NormalReady)
					end
					if CompleteMilestoneTrackerResult and T[Milestone.ScreenVisible] and T[Milestone.DismissStarted] then
						CompleteMilestoneTrackerResult = LoadingMilestoneTelemetryModule.reportContentVisibility(MilestoneSessionMetadata, T[Milestone.ContentVisible .. "/" .. ConstantsModule.ContentId.Title] == true, T[Milestone.ContentVisible .. "/" .. ConstantsModule.ContentId.Creator] == true, T[Milestone.ContentVisible .. "/" .. ConstantsModule.ContentId.Thumbnail] == true)
					end
					if CompleteMilestoneTrackerResult and CompleteMilestoneTrackerResult3 ~= nil then
						CompleteMilestoneTrackerResult = LoadingMilestoneTelemetryModule.reportHoldGateHit(MilestoneSessionMetadata, CompleteMilestoneTrackerResult3)
					end
					if not CompleteMilestoneTrackerResult then
						local v5 = v2
						v2 = nil
						
						if v5 then
							local _ = LoadingMilestoneTrackerModule.discardMilestoneTracker(v5)
						end
						Completed = Outcome.InstrumentationError
					end
				end
				v2 = nil
				reportOutcome(Completed)
			end,
			abort = function(InitializationFailed)
				-- upvalues: v1 (upval), v3 (ref), v2 (ref), LoadingMilestoneTrackerModule (upval), Outcome (upval), LoadingMilestoneTelemetryModule (upval), MilestoneSessionMetadata (ref), reportOutcome (copy)
				if v1 == v3 then
					v1 = nil
					local v4 = v2
					v2 = nil
					local NoV53 = not v4 or LoadingMilestoneTrackerModule.discardMilestoneTracker(v4)
					reportOutcome(if NoV53 then InitializationFailed else Outcome.InstrumentationError)
				end
			end
		}
		v1 = v3
		local StartMilestoneTrackerResult = false
		
		if TryMilestoneOperationModule(function()
			-- upvalues: MilestoneSessionMetadata (ref), LoadingMilestoneTelemetryModule (upval), TreatmentSubcategory (copy), Page (copy), Parent (upval), v2 (ref), StartMilestoneTrackerResult (ref), LoadingMilestoneTrackerModule (upval)
			MilestoneSessionMetadata = LoadingMilestoneTelemetryModule.getMilestoneSessionMetadata(TreatmentSubcategory, Page)
			
			if LoadingMilestoneTelemetryModule.countMilestonesStarted(MilestoneSessionMetadata) then
				local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
				v2 = TimeToInteractiveTracker
				StartMilestoneTrackerResult = LoadingMilestoneTrackerModule.startMilestoneTracker(TimeToInteractiveTracker, MilestoneSessionMetadata)
			end
		end) and StartMilestoneTrackerResult then
			return v3
		else
			v3.abort(AbortReason.InitializationFailed)
			
			return nil
		end
	end,
	AbortReason = AbortReason,
	Page = ConstantsModule.Page,
	Milestone = Milestone,
	DismissSource = ConstantsModule.DismissSource
}