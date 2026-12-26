-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.3ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local CreateAppVisibilityTrackerModule = require(BuildExperience.Telemetry.createAppVisibilityTracker)
local SendBuildExperienceEventModule = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local SummarizeStepsModule = require(BuildExperience.Telemetry.summarizeSteps)

local function getAppLifecycleObserverService()
	local Success, Result = pcall(function()
		return game:GetService("AppLifecycleObserverService")
	end)
	
	return if Success then Result else nil
end

local v1 = nil

local function getIsNeverHidden(): boolean
	return false
end

local function getWallClockSeconds()
	return DateTime.now().UnixTimestampMillis / 1000
end

return function(Callback, p1)
	-- upvalues: getWallClockSeconds (copy), v1 (ref), CreateAppVisibilityTrackerModule (copy), getIsNeverHidden (copy), SummarizeStepsModule (copy), SendBuildExperienceEventModule (copy)
	local p2 = p1 or {}
	local Now = p2.now or getWallClockSeconds
	local AppLifecycleObserverService = nil
	
	if p2.appLifecycleObserverService == nil then
		local Success, Result = pcall(function()
			return game:GetService("AppLifecycleObserverService")
		end)
		AppLifecycleObserverService = if Success then Result else nil
	else
		AppLifecycleObserverService = p2.appLifecycleObserverService
	end
	local IsAppHiddenFunction = nil
	
	if p2.isAppHidden == nil then
		if p2.appLifecycleObserverService == nil then
			if v1 == nil and AppLifecycleObserverService ~= nil then
				v1 = CreateAppVisibilityTrackerModule(AppLifecycleObserverService)
			end
			IsAppHiddenFunction = v1 or getIsNeverHidden
		else
			IsAppHiddenFunction = getIsNeverHidden
		end
	else
		IsAppHiddenFunction = p2.isAppHidden
	end
	local v2 = nil
	local Flag = false
	local IsNotLeft = false
	local Count = 0
	local Count1 = 0
	local Count2 = 0
	local T = {}
	local CombineStatsResult = SummarizeStepsModule.combineStats({})
	local T1 = {}
	local Count3 = 0
	local HeaderExpanded = false
	local NewLargest = 0
	local v3 = nil
	local v4 = 0
	local Count4 = 0
	local List = {}
	
	local function getHiddenSeconds(): number --[[ Line: 122 | Recovered 6 calls inlined by the compiler ]]
		-- upvalues: v3 (ref), NewLargest (ref), Now (copy)
		local v5 = v3
		
		return NewLargest + (if v5 == nil then 0 else math.max(0, Now() - v5))
	end
	
	local function watchVisibility()
		-- upvalues: Count4 (ref), IsAppHiddenFunction (ref), v3 (ref), Now (copy), AppLifecycleObserverService (copy), List (copy), v2 (ref), Flag (ref), Count (ref), NewLargest (ref)
		Count4 += 1
		
		if Count4 > 1 then return end
		if IsAppHiddenFunction() then
			v3 = Now()
		end
		if AppLifecycleObserverService ~= nil then
			table.insert(List, AppLifecycleObserverService.OnHide:Connect(function()
				-- upvalues: v3 (upval), Now (upval), v2 (upval), Flag (upval), Count (upval)
				if v3 == nil then
					v3 = Now()
					
					if v2 ~= nil and not Flag then
						Count += 1
					end
				end
			end))
			table.insert(List, AppLifecycleObserverService.OnUnhide:Connect(function()
				-- upvalues: v3 (upval), NewLargest (upval), Now (upval)
				local v5 = v3
				
				if v5 ~= nil then
					NewLargest += math.max(0, Now() - v5)
					v3 = nil
				end
			end))
		end
	end
	
	local function stopWatchingVisibility() --[[ Line: 160 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Count4 (ref), List (copy), NewLargest (ref), v3 (ref)
		Count4 -= 1
		
		if Count4 > 0 then return end
		for _, Connection in List do
			Connection:Disconnect()
		end
		table.clear(List)
		NewLargest = 0
		v3 = nil
	end
	
	local function getCurrentStats()
		-- upvalues: T (copy), SummarizeStepsModule (upval)
		local List = {}
		
		for _, Value in T do
			table.insert(List, Value)
		end
		return SummarizeStepsModule.combineStats(List)
	end
	
	local function getStats()
		-- upvalues: T (copy), CombineStatsResult (ref), getCurrentStats (copy)
		if next(T) == nil then
			return CombineStatsResult
		else
			return getCurrentStats()
		end
	end
	
	local function isRunning(): boolean --[[ Line: 191 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: v2 (ref), IsNotLeft (ref)
		return v2 ~= nil and not IsNotLeft
	end
	
	local function openSpan(StepName, Identity) --[[ Line: 282 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: T1 (copy), watchVisibility (copy), Now (copy), v3 (ref), NewLargest (ref), getHiddenSeconds (copy)
		if T1[StepName] == nil then
			watchVisibility()
			T1[StepName] = {
				openedAt = Now(),
				hiddenSecondsAtOpen = getHiddenSeconds(),
				identity = Identity
			}
		end
	end
	
	local function closeSpan(StepName)
		-- upvalues: T1 (copy), Now (copy), v3 (ref), NewLargest (ref), Count4 (ref), List (copy), v2 (ref), IsNotLeft (ref), SendBuildExperienceEventModule (upval), Callback (copy), stopWatchingVisibility (copy), getHiddenSeconds (copy), isRunning (copy)
		local Entry = T1[StepName]
		
		if Entry == nil then return end
		local NowResultDelta = Now() - Entry.openedAt - (getHiddenSeconds() - Entry.hiddenSecondsAtOpen)
		T1[StepName] = nil
		stopWatchingVisibility()
		local Copy = table.clone(Entry.identity)
		Copy.openMs = tostring((math.round(math.clamp(NowResultDelta, 0, 1800) * 1000)))
		Copy.whileRunning = tostring(isRunning())
		SendBuildExperienceEventModule("TURN_WORK_OPEN_TIME", Callback(), Copy)
	end
	
	return {
		start = function()
			-- upvalues: v2 (ref), Flag (ref), Now (copy), watchVisibility (copy), v4 (ref), v3 (ref), NewLargest (ref), Count (ref), getHiddenSeconds (copy)
			if v2 ~= nil or Flag then return end
			v2 = Now()
			watchVisibility()
			v4 = getHiddenSeconds()
			
			if v3 ~= nil then
				Count += 1
			end
		end,
		finish = function(p3)
			-- upvalues: v2 (ref), Flag (ref), v3 (ref), NewLargest (ref), Now (copy), v4 (ref), IsNotLeft (ref), Count4 (ref), List (copy), T (copy), CombineStatsResult (ref), SummarizeStepsModule (upval), SendBuildExperienceEventModule (upval), Callback (copy), Count (ref), HeaderExpanded (ref), Count1 (ref), Count2 (ref), stopWatchingVisibility (copy), getHiddenSeconds (copy)
			local v5 = v2
			
			if v5 == nil or Flag then return end
			local Largest = math.max(0, getHiddenSeconds() - v4)
			Flag = true
			IsNotLeft = p3 ~= "left"
			stopWatchingVisibility()
			local Largest1 = math.max(0, (math.round((Now() - v5) * 1000)))
			local Smallest = math.min(Largest1, (math.round(Largest * 1000)))
			local CombineStatsResult1 = nil
			
			if next(T) == nil then
				CombineStatsResult1 = CombineStatsResult
			else
				local List1 = {}
				
				for _, Value in T do
					table.insert(List1, Value)
				end
				CombineStatsResult1 = SummarizeStepsModule.combineStats(List1)
			end
			SendBuildExperienceEventModule("TURN_WORK_FINISHED", Callback(), {
				completed = tostring(p3 == "completed"),
				outcome = tostring(p3),
				turnMs = tostring(Largest1),
				foregroundMs = tostring(Largest1 - Smallest),
				backgroundMs = tostring(Smallest),
				backgroundCount = tostring(Count),
				stepCount = tostring(CombineStatsResult1.count),
				titleHeading = tostring(CombineStatsResult1.titleSources.heading or 0),
				titleSummary = tostring(CombineStatsResult1.titleSources.summary or 0),
				titleFallback = tostring(CombineStatsResult1.titleSources.fallback or 0),
				titleFailed = tostring(CombineStatsResult1.titleSources.failed or 0),
				titleAskedUser = tostring(CombineStatsResult1.titleSources.askedUser or 0),
				fallbackTools = SummarizeStepsModule.joinFallbackTools(CombineStatsResult1.fallbackTools),
				headerExpanded = tostring(HeaderExpanded),
				headerToggleCount = tostring(Count1),
				stepToggleCount = tostring(Count2)
			})
		end,
		setSegmentSteps = function(Key, p4)
			-- upvalues: T (copy), CombineStatsResult (ref), SummarizeStepsModule (upval)
			if p4 == nil then
				T[Key] = nil
				
				return
			end
			T[Key] = p4
			local List = {}
			
			for _, Value in T do
				table.insert(List, Value)
			end
			CombineStatsResult = SummarizeStepsModule.combineStats(List)
		end,
		setHeaderExpanded = function(Value)
			-- upvalues: HeaderExpanded (ref)
			HeaderExpanded = Value
		end,
		recordHeaderToggle = function(p5)
			-- upvalues: Count1 (ref), SendBuildExperienceEventModule (upval), Callback (copy), v2 (ref), IsNotLeft (ref), T (copy), SummarizeStepsModule (upval), isRunning (copy)
			Count1 += 1
			local Str = "TURN_WORK_TOGGLE"
			local CallbackResult = Callback()
			local Data = {
				target = "header",
				expanded = tostring(p5),
				whileRunning = tostring(isRunning())
			}
			local List = {}
			
			for _, Value in T do
				table.insert(List, Value)
			end
			Data.stepCount = tostring(SummarizeStepsModule.combineStats(List).count)
			SendBuildExperienceEventModule(Str, CallbackResult, Data)
		end,
		recordStepToggle = function(p6, p7)
			-- upvalues: Count2 (ref), SendBuildExperienceEventModule (upval), Callback (copy), v2 (ref), IsNotLeft (ref), T (copy), SummarizeStepsModule (upval), isRunning (copy)
			Count2 += 1
			local Str = "TURN_WORK_TOGGLE"
			local CallbackResult = Callback()
			local Data = {
				target = "step",
				stepIndex = tostring(p6),
				expanded = tostring(p7),
				whileRunning = tostring(isRunning())
			}
			local List = {}
			
			for _, Value in T do
				table.insert(List, Value)
			end
			Data.stepCount = tostring(SummarizeStepsModule.combineStats(List).count)
			SendBuildExperienceEventModule(Str, CallbackResult, Data)
		end,
		markTurnDone = function()
			-- upvalues: IsNotLeft (ref)
			IsNotLeft = true
		end,
		openHeaderSpan = function()
			-- upvalues: T1 (copy), watchVisibility (copy), Now (copy), v3 (ref), NewLargest (ref), getHiddenSeconds (copy)
			local Identity = { target = "header" }
			
			if T1.header == nil then
				watchVisibility()
				T1.header = {
					openedAt = Now(),
					hiddenSecondsAtOpen = getHiddenSeconds(),
					identity = Identity
				}
			end
		end,
		closeHeaderSpan = function()
			-- upvalues: closeSpan (copy)
			closeSpan("header")
		end,
		openStepSpan = function(p8): number
			-- upvalues: Count3 (ref), T1 (copy), watchVisibility (copy), Now (copy), v3 (ref), NewLargest (ref), getHiddenSeconds (copy), openSpan (copy)
			Count3 += 1
			local StepName: string = `step{Count3}`
			local Data = { target = "step", stepIndex = tostring(p8) }
			openSpan(StepName, Data)
			return Count3
		end,
		closeStepSpan = function(p8)
			-- upvalues: closeSpan (copy)
			closeSpan(`step{p8}`)
		end
	}
end