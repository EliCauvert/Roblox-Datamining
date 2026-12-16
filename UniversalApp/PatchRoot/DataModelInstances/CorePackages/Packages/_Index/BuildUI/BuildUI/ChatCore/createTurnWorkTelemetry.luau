local _ = require(script:FindFirstAncestor("BuildUI").ChatHost)
local CreateAppVisibilityTrackerModule = require(script.Parent.createAppVisibilityTracker)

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
	-- upvalues: getWallClockSeconds (copy), v1 (ref), CreateAppVisibilityTrackerModule (copy), getIsNeverHidden (copy)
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
	local v3 = nil
	local NewLargest = 0
	local Count = 0
	local HeaderToggleCount = 0
	local StepToggleCount = 0
	local Amounts = {}
	local v4 = 0
	local HeaderExpanded = false
	local List = {}
	
	local function closeBackground()
		-- upvalues: v3 (ref), NewLargest (ref), Now (copy)
		if v3 ~= nil then
			NewLargest += math.max(0, Now() - v3)
			v3 = nil
		end
	end
	
	local function _(): number
		-- upvalues: Amounts (copy)
		local Total = 0
		
		for _, amount in Amounts do
			Total += amount
		end
		return Total
	end
	
	local _ = function(): boolean
		-- upvalues: v2 (ref), Flag (ref)
		return v2 ~= nil and not Flag
	end
	
	return {
		start = function()
			-- upvalues: v2 (ref), Flag (ref), Now (copy), IsAppHiddenFunction (ref), v3 (ref), Count (ref), AppLifecycleObserverService (copy), List (copy), closeBackground (copy)
			if v2 ~= nil or Flag then return end
			v2 = Now()
			
			if IsAppHiddenFunction() then
				v3 = v2
				Count += 1
			end
			if AppLifecycleObserverService ~= nil then
				table.insert(List, AppLifecycleObserverService.OnHide:Connect(function()
					-- upvalues: v3 (upval), Now (upval), Count (upval)
					if v3 == nil then
						v3 = Now()
						Count += 1
					end
				end))
				table.insert(List, AppLifecycleObserverService.OnUnhide:Connect(closeBackground))
			end
		end,
		finish = function(Outcome)
			-- upvalues: v2 (ref), Flag (ref), List (copy), v3 (ref), NewLargest (ref), Now (copy), p1 (copy), Callback (copy), Count (ref), Amounts (copy), v4 (ref), HeaderExpanded (ref), HeaderToggleCount (ref), StepToggleCount (ref)
			local v5 = v2
			
			if v5 == nil or Flag then return end
			Flag = true
			
			for _, Connection in List do
				Connection:Disconnect()
			end
			table.clear(List)
			
			if v3 ~= nil then
				NewLargest += math.max(0, Now() - v3)
				v3 = nil
			end
			local Largest = math.max(0, (math.round((Now() - v5) * 1000)))
			local Smallest = math.min(Largest, (math.round(NewLargest * 1000)))
			
			if p1 ~= nil and p1.onTurnWorkFinished ~= nil then
				local OnTurnWorkFinishedFunction: (any, any) -> () = p1.onTurnWorkFinished
				local CallbackResult = Callback()
				local config = {
					completed = Outcome == "completed",
					outcome = Outcome,
					turnMs = Largest,
					foregroundMs = Largest - Smallest,
					backgroundMs = Smallest,
					backgroundCount = Count
				}
				local StepCount = nil
				
				if next(Amounts) == nil then
					StepCount = v4
				else
					StepCount = 0
					
					for _, amount in Amounts do
						StepCount += amount
					end
				end
				config.stepCount = StepCount
				config.headerExpanded = HeaderExpanded
				config.headerToggleCount = HeaderToggleCount
				config.stepToggleCount = StepToggleCount
				OnTurnWorkFinishedFunction(CallbackResult, config)
			end
		end,
		setSegmentStepCount = function(Key, p3)
			-- upvalues: Amounts (copy), v4 (ref)
			if p3 == nil then
				Amounts[Key] = nil
				
				return
			end
			Amounts[Key] = p3
			local Total = 0
			
			for _, amount in Amounts do
				Total += amount
			end
			v4 = Total
		end,
		setHeaderExpanded = function(Value)
			-- upvalues: HeaderExpanded (ref)
			HeaderExpanded = Value
		end,
		recordHeaderToggle = function(Expanded)
			-- upvalues: HeaderToggleCount (ref), p1 (copy), Callback (copy), v2 (ref), Flag (ref), Amounts (copy)
			HeaderToggleCount += 1
			
			if p1 ~= nil and p1.onTurnWorkToggle ~= nil then
				local OnTurnWorkToggleFunction: (any, any) -> () = p1.onTurnWorkToggle
				local CallbackResult = Callback()
				local config = {
					target = "header",
					expanded = Expanded,
					whileRunning = v2 ~= nil and not Flag
				}
				local StepCount = 0
				
				for _, amount in Amounts do
					StepCount += amount
				end
				config.stepCount = StepCount
				OnTurnWorkToggleFunction(CallbackResult, config)
			end
		end,
		recordStepToggle = function(StepIndex, Expanded)
			-- upvalues: StepToggleCount (ref), p1 (copy), Callback (copy), v2 (ref), Flag (ref), Amounts (copy)
			StepToggleCount += 1
			
			if p1 ~= nil and p1.onTurnWorkToggle ~= nil then
				local OnTurnWorkToggleFunction: (any, any) -> () = p1.onTurnWorkToggle
				local CallbackResult = Callback()
				local config = {
					target = "step",
					stepIndex = StepIndex,
					expanded = Expanded,
					whileRunning = v2 ~= nil and not Flag
				}
				local StepCount = 0
				
				for _, amount in Amounts do
					StepCount += amount
				end
				config.stepCount = StepCount
				OnTurnWorkToggleFunction(CallbackResult, config)
			end
		end
	}
end