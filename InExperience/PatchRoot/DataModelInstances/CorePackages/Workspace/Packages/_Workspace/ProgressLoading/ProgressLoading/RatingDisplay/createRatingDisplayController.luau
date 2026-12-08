local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local SignalsModule = require(Parent.Signals)
local _ = require(Parent.DataHydration.DataHydrationTypes)
local ExperienceGuidelinesModule = require(Parent.DataHydration.ExperienceGuidelines)
local FFlagDataHydrationAccountResetGenerationModule = require(Parent.DataHydration.FFlagDataHydrationAccountResetGeneration)
local FIntGameJoinRatingDisplayDurationMsModule = require(ProgressLoading.Flags.FIntGameJoinRatingDisplayDurationMs)
local FIntGameJoinRatingResolveWaitMsModule = require(ProgressLoading.Flags.FIntGameJoinRatingResolveWaitMs)
local _ = require(script.Parent.RatingDisplayControllerTypes)

local function _(p1): boolean
	return p1.sourceType == "RATING_SOURCE_TYPE_RA" and type(p1.rating) == "string" and p1.rating ~= ""
end

local _ = function(p1): boolean
	return p1.tier == "RATING_TIER_MATURE"
end

return function(p1, p2)
	-- upvalues: ExperienceGuidelinesModule (copy), FIntGameJoinRatingDisplayDurationMsModule (copy), FIntGameJoinRatingResolveWaitMsModule (copy), SignalsModule (copy), FFlagDataHydrationAccountResetGenerationModule (copy)
	local GetAndFetchRatingDisplayFunction = nil
	local GetAccountResetGenerationFunction = nil
	
	if p2 and p2.getAndFetchRatingDisplay then
		GetAndFetchRatingDisplayFunction = p2.getAndFetchRatingDisplay
		GetAccountResetGenerationFunction = p2.getAccountResetGeneration
	else
		local ExperienceGuidelinesStore = ExperienceGuidelinesModule.getExperienceGuidelinesStore()
		GetAndFetchRatingDisplayFunction = ExperienceGuidelinesStore.getAndFetchRatingDisplay
		GetAccountResetGenerationFunction = ExperienceGuidelinesStore.getRatingDisplayAccountResetGeneration
	end
	local Signal, Signal2 = SignalsModule.createSignal(if p1.showedMaturityRating then "Suppressed" else "Resolving")
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local Signal3, Signal2_2 = SignalsModule.createSignal(false)
	local Signal4, Signal2_3 = SignalsModule.createSignal(false)
	local Computed = SignalsModule.createComputed(function(p3)
		-- upvalues: Signal1 (copy)
		local SignalResult = Signal1(p3)
		
		return if SignalResult then SignalResult.displayRating else nil
	end)
	local Computed1 = SignalsModule.createComputed(function(p3): boolean
		-- upvalues: Computed (copy)
		local ComputedResult = Computed(p3)
		
		return ComputedResult ~= nil and ComputedResult.tier == "RATING_TIER_MATURE"
	end)
	local Flag = false
	local Flag1 = false
	local Flag2 = false
	local UniverseId = nil
	local ClockTime = nil
	local DelayedThread = nil
	local DelayedThread1 = nil
	
	local function _(p3)
		if p3 then
			task.cancel(p3)
		end
		return nil
	end
	
	local Effect: (() -> ())? = if p1.showedMaturityRating then nil else SignalsModule.createEffect(function(p3)
		-- upvalues: p1 (copy), UniverseId (ref), DelayedThread (ref), ClockTime (ref), Signal2_1 (copy), Signal2 (copy), Flag2 (ref), Signal2_3 (copy), FFlagDataHydrationAccountResetGenerationModule (upval), GetAccountResetGenerationFunction (ref), GetAndFetchRatingDisplayFunction (ref), Signal2_2 (copy), Flag1 (ref)
		local UniverseId1: number = p1.getUniverseId(p3)
		
		if UniverseId1 <= 0 then return end
		if UniverseId ~= nil then
			if UniverseId == UniverseId1 then return end
			UniverseId = nil
			local DelayedThread1 = DelayedThread
			
			if DelayedThread1 then
				task.cancel(DelayedThread1)
			end
			DelayedThread = nil
			ClockTime = nil
			Signal2_1(nil)
			Signal2("Resolving")
			
			if Flag2 then
				Signal2_3(true)
			end
		end
		if FFlagDataHydrationAccountResetGenerationModule and GetAccountResetGenerationFunction then
			GetAccountResetGenerationFunction(p3)
		end
		local AndFetchRatingDisplay = GetAndFetchRatingDisplayFunction(UniverseId1)
		local StatusResult = AndFetchRatingDisplay.status(p3)
		local IsFailed = StatusResult == "Failed"
		Signal2_2(IsFailed)
		
		if IsFailed and Flag1 then
			Signal2_3(true)
		end
		if StatusResult ~= "Ready" then return end
		UniverseId = UniverseId1
		local DataResult = AndFetchRatingDisplay.data(p3)
		local DisplayRating = if DataResult then DataResult.displayRating else nil
		
		if DisplayRating and (DisplayRating.sourceType == "RATING_SOURCE_TYPE_RA" and (type(DisplayRating.rating) == "string" and DisplayRating.rating ~= "")) then
			Signal2_1({ universeId = UniverseId1, displayRating = DisplayRating })
			Signal2("WaitingForPresentation")
			
			return
		else
			Signal2("Suppressed")
		end
	end)
	
	local _ = function(p3)
		-- upvalues: Flag (ref), Effect (ref), DelayedThread (ref), DelayedThread1 (ref), Signal2 (copy)
		Flag = true
		
		if Effect then
			Effect()
			Effect = nil
		end
		local DelayedThread2 = DelayedThread
		
		if DelayedThread2 then
			task.cancel(DelayedThread2)
		end
		DelayedThread = nil
		local DelayedThread3 = DelayedThread1
		
		if DelayedThread3 then
			task.cancel(DelayedThread3)
		end
		DelayedThread1 = nil
		
		if p3 then
			Signal2(p3)
		end
	end
	
	return {
		getPhase = Signal,
		getDisplayRating = Computed,
		getRequiresHold = Computed1,
		getCanDismiss = SignalsModule.createComputed(function(p3)
			-- upvalues: Signal (copy), Signal3 (copy), Signal4 (copy), Computed1 (copy)
			local SignalResult = Signal(p3)
			
			return (if SignalResult == "Resolving" then Signal3(p3) else SignalResult ~= "WaitingForPresentation" and SignalResult ~= "Displaying" or not Computed1(p3)) or Signal4(p3)
		end),
		getRemainingMs = function()
			-- upvalues: Signal (copy), FIntGameJoinRatingDisplayDurationMsModule (copy), ClockTime (ref)
			local SignalResult = Signal(false)
			
			return if SignalResult == "WaitingForPresentation" then FIntGameJoinRatingDisplayDurationMsModule elseif SignalResult == "Displaying" and ClockTime then math.max(0, FIntGameJoinRatingDisplayDurationMsModule - (os.clock() - ClockTime) * 1000) else 0
		end,
		setLoadingReady = function()
			-- upvalues: Flag (ref), Flag1 (ref), Signal3 (copy), Signal2_3 (copy), DelayedThread1 (ref), FIntGameJoinRatingResolveWaitMsModule (copy), Flag2 (ref), Signal (copy)
			if Flag or Flag1 then return end
			Flag1 = true
			
			if Signal3(false) then
				Signal2_3(true)
				
				return
			else
				DelayedThread1 = task.delay(FIntGameJoinRatingResolveWaitMsModule / 1000, function()
					-- upvalues: DelayedThread1 (upval), Flag2 (upval), Signal (upval), Signal2_3 (upval)
					DelayedThread1 = nil
					Flag2 = true
					
					if Signal(false) == "Resolving" then
						Signal2_3(true)
					end
				end)
			end
		end,
		reportPresented = function()
			-- upvalues: Flag (ref), Signal (copy), ClockTime (ref), Signal2 (copy), DelayedThread (ref), FIntGameJoinRatingDisplayDurationMsModule (copy)
			if not Flag and Signal(false) == "WaitingForPresentation" then
				ClockTime = os.clock()
				Signal2("Displaying")
				DelayedThread = task.delay(FIntGameJoinRatingDisplayDurationMsModule / 1000, function()
					-- upvalues: DelayedThread (upval), Signal2 (upval)
					DelayedThread = nil
					Signal2("Complete")
				end)
				
				return
			end
		end,
		abort = function()
			-- upvalues: Signal (copy), Flag (ref), Effect (ref), DelayedThread (ref), DelayedThread1 (ref), Signal2 (copy)
			local SignalResult = Signal(false)
			local Aborted = if SignalResult == "Complete" or SignalResult == "Suppressed" then nil else "Aborted"
			Flag = true
			
			if Effect then
				Effect()
				Effect = nil
			end
			local DelayedThread2 = DelayedThread
			
			if DelayedThread2 then
				task.cancel(DelayedThread2)
			end
			DelayedThread = nil
			local DelayedThread3 = DelayedThread1
			
			if DelayedThread3 then
				task.cancel(DelayedThread3)
			end
			DelayedThread1 = nil
			
			if Aborted then
				Signal2(Aborted)
			end
		end,
		destroy = function()
			-- upvalues: Flag (ref), Effect (ref), DelayedThread (ref), DelayedThread1 (ref)
			Flag = true
			
			if Effect then
				Effect()
				Effect = nil
			end
			local DelayedThread2 = DelayedThread
			
			if DelayedThread2 then
				task.cancel(DelayedThread2)
			end
			DelayedThread = nil
			local DelayedThread3 = DelayedThread1
			
			if DelayedThread3 then
				task.cancel(DelayedThread3)
			end
			DelayedThread1 = nil
		end
	}
end