local _ = require(script:FindFirstAncestor("BuildUI").ChatHost)
local CreateAppVisibilityTrackerModule = require(script.Parent.createAppVisibilityTracker)
local SummarizeStepsModule = require(script.Parent.summarizeSteps)

local function _()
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

return function(p1, Callback, p2)
	-- upvalues: getWallClockSeconds (copy), v1 (ref), CreateAppVisibilityTrackerModule (copy), getIsNeverHidden (copy), SummarizeStepsModule (copy)
	local P1 = p2 or {}
	local Now = P1.now or getWallClockSeconds
	local AppLifecycleObserverService = nil
	
	if P1.appLifecycleObserverService == nil then
		local Success, Result = pcall(function()
			return game:GetService("AppLifecycleObserverService")
		end)
		AppLifecycleObserverService = if Success then Result else nil
	else
		AppLifecycleObserverService = P1.appLifecycleObserverService
	end
	local IsAppHiddenFunction = nil
	
	if P1.isAppHidden == nil then
		if P1.appLifecycleObserverService == nil then
			if v1 == nil and AppLifecycleObserverService ~= nil then
				v1 = CreateAppVisibilityTrackerModule(AppLifecycleObserverService)
			end
			IsAppHiddenFunction = v1 or getIsNeverHidden
		else
			IsAppHiddenFunction = getIsNeverHidden
		end
	else
		IsAppHiddenFunction = P1.isAppHidden
	end
	local v2 = nil
	local Flag = false
	local IsNotLeft = false
	local Count = 0
	local HeaderToggleCount = 0
	local StepToggleCount = 0
	local t = {}
	local CombineStatsResult = SummarizeStepsModule.combineStats({})
	local t1 = {}
	local Count1 = 0
	local HeaderExpanded = false
	local NewLargest = 0
	local v3 = nil
	local v4 = 0
	local Count2 = 0
	local Tbl = {}
	
	local function _(): number
		-- upvalues: v3 (ref), NewLargest (ref), Now (copy)
		local v5 = v3
		
		return NewLargest + (if v5 == nil then 0 else math.max(0, Now() - v5))
	end
	
	local function watchVisibility()
		-- upvalues: Count2 (ref), IsAppHiddenFunction (ref), v3 (ref), Now (copy), AppLifecycleObserverService (copy), Tbl (copy), v2 (ref), Flag (ref), Count (ref), NewLargest (ref)
		Count2 += 1
		
		if Count2 > 1 then return end
		if IsAppHiddenFunction() then
			v3 = Now()
		end
		if AppLifecycleObserverService ~= nil then
			table.insert(Tbl, AppLifecycleObserverService.OnHide:Connect(function()
				-- upvalues: v3 (upval), Now (upval), v2 (upval), Flag (upval), Count (upval)
				if v3 == nil then
					v3 = Now()
					
					if v2 ~= nil and not Flag then
						Count += 1
					end
				end
			end))
			table.insert(Tbl, AppLifecycleObserverService.OnUnhide:Connect(function()
				-- upvalues: v3 (upval), NewLargest (upval), Now (upval)
				local v5 = v3
				
				if v5 ~= nil then
					NewLargest += math.max(0, Now() - v5)
					v3 = nil
				end
			end))
		end
	end
	
	local _ = function()
		-- upvalues: Count2 (ref), Tbl (copy), NewLargest (ref), v3 (ref)
		Count2 -= 1
		
		if Count2 > 0 then return end
		for _, Connection in Tbl do
			Connection:Disconnect()
		end
		table.clear(Tbl)
		NewLargest = 0
		v3 = nil
	end
	
	local function getCurrentStats()
		-- upvalues: t (copy), SummarizeStepsModule (upval)
		local List = {}
		
		for _, value in t do
			table.insert(List, value)
		end
		return SummarizeStepsModule.combineStats(List)
	end
	
	local _ = function()
		-- upvalues: t (copy), CombineStatsResult (ref), getCurrentStats (copy)
		return if next(t) == nil then CombineStatsResult else getCurrentStats()
	end
	
	local _ = function(): boolean
		-- upvalues: v2 (ref), IsNotLeft (ref)
		return v2 ~= nil and not IsNotLeft
	end
	
	local _ = function(Key, Target, StepIndex)
		-- upvalues: t1 (copy), watchVisibility (copy), Now (copy), v3 (ref), NewLargest (ref)
		if t1[Key] == nil then
			watchVisibility()
			local v5 = v3
			t1[Key] = {
				openedAt = Now(),
				hiddenSecondsAtOpen = NewLargest + (if v5 == nil then 0 else math.max(0, Now() - v5)),
				target = Target,
				stepIndex = StepIndex
			}
			
			return
		end
	end
	
	local function closeSpan(StepName)
		-- upvalues: t1 (copy), Now (copy), v3 (ref), NewLargest (ref), Count2 (ref), Tbl (copy), p1 (copy), Callback (copy), v2 (ref), IsNotLeft (ref)
		local Entry = t1[StepName]
		
		if Entry == nil then return end
		local v5 = v3
		local NowResultDelta = Now() - Entry.openedAt - (NewLargest + (if v5 == nil then 0 else math.max(0, Now() - v5)) - Entry.hiddenSecondsAtOpen)
		t1[StepName] = nil
		Count2 -= 1
		
		if Count2 <= 0 then
			for _, Connection in Tbl do
				Connection:Disconnect()
			end
			table.clear(Tbl)
			NewLargest = 0
			v3 = nil
		end
		if p1 ~= nil and p1.onTurnWorkOpenTime ~= nil then
			p1.onTurnWorkOpenTime(Callback(), {
				target = Entry.target,
				stepIndex = Entry.stepIndex,
				openMs = math.round(math.clamp(NowResultDelta, 0, 1800) * 1000),
				whileRunning = v2 ~= nil and not IsNotLeft
			})
		end
	end
	
	return {
		start = function()
			-- upvalues: v2 (ref), Flag (ref), Now (copy), watchVisibility (copy), v4 (ref), v3 (ref), NewLargest (ref), Count (ref)
			if v2 ~= nil or Flag then return end
			v2 = Now()
			watchVisibility()
			local v6 = v3
			v4 = NewLargest + (if v6 == nil then 0 else math.max(0, Now() - v6))
			
			if v3 ~= nil then
				Count += 1
			end
		end,
		finish = function(Outcome)
			-- upvalues: v2 (ref), Flag (ref), v3 (ref), NewLargest (ref), Now (copy), v4 (ref), IsNotLeft (ref), Count2 (ref), Tbl (copy), t (copy), CombineStatsResult (ref), SummarizeStepsModule (upval), p1 (copy), Callback (copy), Count (ref), HeaderExpanded (ref), HeaderToggleCount (ref), StepToggleCount (ref)
			local v6 = v2
			
			if v6 == nil or Flag then return end
			local v7 = v3
			local Largest = math.max(0, NewLargest + (if v7 == nil then 0 else math.max(0, Now() - v7)) - v4)
			Flag = true
			IsNotLeft = Outcome ~= "left"
			Count2 -= 1
			
			if Count2 <= 0 then
				for _, Connection in Tbl do
					Connection:Disconnect()
				end
				table.clear(Tbl)
				NewLargest = 0
				v3 = nil
			end
			local Largest1 = math.max(0, (math.round((Now() - v6) * 1000)))
			local Smallest = math.min(Largest1, (math.round(Largest * 1000)))
			local CombineStatsResult1 = nil
			
			if next(t) == nil then
				CombineStatsResult1 = CombineStatsResult
			else
				local List = {}
				
				for _, value in t do
					table.insert(List, value)
				end
				CombineStatsResult1 = SummarizeStepsModule.combineStats(List)
			end
			if p1 ~= nil and p1.onTurnWorkFinished ~= nil then
				p1.onTurnWorkFinished(Callback(), {
					completed = Outcome == "completed",
					outcome = Outcome,
					turnMs = Largest1,
					foregroundMs = Largest1 - Smallest,
					backgroundMs = Smallest,
					backgroundCount = Count,
					stepCount = CombineStatsResult1.count,
					titleHeading = CombineStatsResult1.titleSources.heading or 0,
					titleSummary = CombineStatsResult1.titleSources.summary or 0,
					titleFallback = CombineStatsResult1.titleSources.fallback or 0,
					titleFailed = CombineStatsResult1.titleSources.failed or 0,
					titleAskedUser = CombineStatsResult1.titleSources.askedUser or 0,
					fallbackTools = SummarizeStepsModule.joinFallbackTools(CombineStatsResult1.fallbackTools),
					headerExpanded = HeaderExpanded,
					headerToggleCount = HeaderToggleCount,
					stepToggleCount = StepToggleCount
				})
			end
		end,
		setSegmentStepCount = function(Key, Count)
			-- upvalues: t (copy), CombineStatsResult (ref), SummarizeStepsModule (upval)
			if Count == nil then
				t[Key] = nil
				
				return
			end
			local config = { count = Count, titleSources = {}, fallbackTools = {} }
			
			if config == nil then
				t[Key] = nil
				
				return
			end
			t[Key] = config
			local List = {}
			
			for _, value in t do
				table.insert(List, value)
			end
			CombineStatsResult = SummarizeStepsModule.combineStats(List)
		end,
		setSegmentSteps = function(Key, p3)
			-- upvalues: t (copy), CombineStatsResult (ref), SummarizeStepsModule (upval)
			if p3 == nil then
				t[Key] = nil
				
				return
			end
			t[Key] = p3
			local List = {}
			
			for _, value in t do
				table.insert(List, value)
			end
			CombineStatsResult = SummarizeStepsModule.combineStats(List)
		end,
		setHeaderExpanded = function(Value)
			-- upvalues: HeaderExpanded (ref)
			HeaderExpanded = Value
		end,
		recordHeaderToggle = function(Expanded)
			-- upvalues: HeaderToggleCount (ref), p1 (copy), Callback (copy), v2 (ref), IsNotLeft (ref), t (copy), SummarizeStepsModule (upval)
			HeaderToggleCount += 1
			
			if p1 ~= nil and p1.onTurnWorkToggle ~= nil then
				local OnTurnWorkToggleFunction: (any, any) -> () = p1.onTurnWorkToggle
				local CallbackResult = Callback()
				local config = {
					target = "header",
					expanded = Expanded,
					whileRunning = v2 ~= nil and not IsNotLeft
				}
				local List = {}
				
				for _, value in t do
					table.insert(List, value)
				end
				config.stepCount = SummarizeStepsModule.combineStats(List).count
				OnTurnWorkToggleFunction(CallbackResult, config)
			end
		end,
		recordStepToggle = function(StepIndex, Expanded)
			-- upvalues: StepToggleCount (ref), p1 (copy), Callback (copy), v2 (ref), IsNotLeft (ref), t (copy), SummarizeStepsModule (upval)
			StepToggleCount += 1
			
			if p1 ~= nil and p1.onTurnWorkToggle ~= nil then
				local OnTurnWorkToggleFunction: (any, any) -> () = p1.onTurnWorkToggle
				local CallbackResult = Callback()
				local config = {
					target = "step",
					stepIndex = StepIndex,
					expanded = Expanded,
					whileRunning = v2 ~= nil and not IsNotLeft
				}
				local List = {}
				
				for _, value in t do
					table.insert(List, value)
				end
				config.stepCount = SummarizeStepsModule.combineStats(List).count
				OnTurnWorkToggleFunction(CallbackResult, config)
			end
		end,
		markTurnDone = function()
			-- upvalues: IsNotLeft (ref)
			IsNotLeft = true
		end,
		openHeaderSpan = function()
			-- upvalues: t1 (copy), watchVisibility (copy), Now (copy), v3 (ref), NewLargest (ref)
			if t1.header == nil then
				watchVisibility()
				local v8 = v3
				t1.header = {
					target = "header",
					stepIndex = nil,
					openedAt = Now(),
					hiddenSecondsAtOpen = NewLargest + (if v8 == nil then 0 else math.max(0, Now() - v8))
				}
				
				return
			end
		end,
		closeHeaderSpan = function()
			-- upvalues: closeSpan (copy)
			closeSpan("header")
		end,
		openStepSpan = function(StepIndex): number
			-- upvalues: Count1 (ref), t1 (copy), watchVisibility (copy), Now (copy), v3 (ref), NewLargest (ref)
			Count1 += 1
			local StepName: string = `step{Count1}`
			
			if t1[StepName] == nil then
				watchVisibility()
				local v8 = v3
				t1[StepName] = {
					target = "step",
					openedAt = Now(),
					hiddenSecondsAtOpen = NewLargest + (if v8 == nil then 0 else math.max(0, Now() - v8)),
					stepIndex = StepIndex
				}
			end
			return Count1
		end,
		closeStepSpan = function(p4)
			-- upvalues: closeSpan (copy)
			closeSpan(`step{p4}`)
		end
	}
end