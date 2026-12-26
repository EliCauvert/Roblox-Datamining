-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.5ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local UnifiedEventLogEnumsModule = require(script.Parent.Parent.UnifiedEventLogEnums)
local _ = require(script.Parent.Parent.Generated.UnifiedEventTypes)
local MarketplaceUnifiedAction = UnifiedEventLogEnumsModule.MarketplaceUnifiedAction
local MarketplaceUnifiedActionNumbers = UnifiedEventLogEnumsModule.MarketplaceUnifiedActionNumbers
local SendAXCounterV2Module = require(script.Parent.Parent.sendAXCounterV2)
local UnifiedEventEnumsModule = require(Parent.UnifiedEventEnums)
local IsRunningInStudioFunction = require(Parent.AppCommonLib).isRunningInStudio
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local FIntAXUnifiedEventCounterFlushSeconds = AvatarExperienceFlagsModule.FIntAXUnifiedEventCounterFlushSeconds
local FIntAXUnifiedEventCounterImpressionFlushSeconds = AvatarExperienceFlagsModule.FIntAXUnifiedEventCounterImpressionFlushSeconds
local FIntAXUnifiedEventCounterMaxKeys = AvatarExperienceFlagsModule.FIntAXUnifiedEventCounterMaxKeys
local FIntAXUnifiedEventCounterIdleSeconds = AvatarExperienceFlagsModule.FIntAXUnifiedEventCounterIdleSeconds
local FFlagAXUnifiedEventCounterDebugLogs = AvatarExperienceFlagsModule.FFlagAXUnifiedEventCounterDebugLogs
local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceFlagsModule.FFlagAXUnifiedEventStrictPayloads
local Set = {
	[MarketplaceUnifiedAction.PURCHASE_ATTEMPT] = true,
	[MarketplaceUnifiedAction.PURCHASE_SUCCESS] = true
}
local Set1 = {
	[MarketplaceUnifiedAction.ITEM_IMPRESSION] = true,
	[MarketplaceUnifiedAction.WIDGET_IMPRESSION] = true,
	[MarketplaceUnifiedAction.UI_ELEMENT_IMPRESSION] = true,
	[MarketplaceUnifiedAction.WIDGET_LOADED] = true
}

local function newWindow(Label, MaxSeconds, TracksPhase)
	return {
		keyCount = 0,
		pendingFlush = nil,
		recordCount = 0,
		armedAtCount = 0,
		waitedSeconds = 0,
		label = Label,
		maxSeconds = MaxSeconds,
		buckets = {},
		tracksPhase = TracksPhase
	}
end

local Short = newWindow("short", FIntAXUnifiedEventCounterFlushSeconds, false)
local Long = newWindow("long", FIntAXUnifiedEventCounterImpressionFlushSeconds, true)
local NavigationOpaquePage = nil
local T = {}

local function invertEnum(MarketplaceUnifiedSurfaceNumbers)
	local T = {}
	
	for i, MarketplaceUnifiedSurfaceNumber in MarketplaceUnifiedSurfaceNumbers do
		T[tostring(MarketplaceUnifiedSurfaceNumber)] = tostring(i)
	end
	return T
end

local InvertEnumResult = invertEnum(if FFlagAXUnifiedEventStrictPayloads then MarketplaceUnifiedActionNumbers else MarketplaceUnifiedAction)
local InvertEnumResult1 = invertEnum(UnifiedEventEnumsModule.MarketplaceUnifiedSurfaceNumbers)

local function toDimensionString(NavigationPage): string --[[ Line: 137 | Recovered 2 calls inlined by the compiler ]]
	return if NavigationPage == nil or NavigationPage == "" then "Unknown" else tostring(NavigationPage)
end

local function toElementNameDimension(ElementName): string
	-- upvalues: toDimensionString (copy)
	local DimensionString: string = toDimensionString(ElementName)
	while true do
		local Replaced = string.gsub(DimensionString, "[_:%-]%d+$", "")
		if Replaced == DimensionString or Replaced == "" then
			break
		end
		DimensionString = Replaced
	end
	return DimensionString
end

local function toEnumName(Action, p1) --[[ Line: 161 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: FFlagAXUnifiedEventStrictPayloads (copy)
	if FFlagAXUnifiedEventStrictPayloads then
		local Text: string = if Action == nil then "" else tostring(Action)
		
		return if Text == "" then "Unknown" else p1[Text] or Text
	elseif Action == nil or Action == "" then
		return "Unknown"
	else
		local Text = tostring(Action)
		
		return p1[Text] or Text
	end
end

local function debugEnabled() --[[ Line: 182 | Recovered 5 calls inlined by the compiler ]]
	-- upvalues: FFlagAXUnifiedEventCounterDebugLogs (copy), IsRunningInStudioFunction (copy)
	return FFlagAXUnifiedEventCounterDebugLogs and IsRunningInStudioFunction()
end

local function describe(Dimensions): string
	return string.format("action=%s surface=%s page=%s element=%s filterPass=%s conforms=%s", Dimensions.action, Dimensions.surface, Dimensions.navigationPage, Dimensions.elementName or "-", Dimensions.filterPass or "-", Dimensions.conforms or "-")
end

local function bucketKey(Dimensions): string
	return table.concat({
		Dimensions.action, Dimensions.surface, Dimensions.navigationPage,
		Dimensions.elementName or "", Dimensions.filterPass or "",
		Dimensions.conforms or ""
	}, "|")
end

local function peekPhase(Key): string --[[ Line: 213 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: T (ref)
	return if T[Key] then "Continued" else "Initial"
end

local function takePhase(Key): string --[[ Line: 219 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: T (ref), peekPhase (copy)
	local PeekPhaseResult: string = peekPhase(Key)
	T[Key] = true
	
	return PeekPhaseResult
end

local function emit(Dimensions, Count, Phase)
	-- upvalues: FFlagAXUnifiedEventCounterDebugLogs (copy), IsRunningInStudioFunction (copy), describe (copy), SendAXCounterV2Module (copy), debugEnabled (copy)
	local Data = {
		action = Dimensions.action,
		surface = Dimensions.surface,
		navigationPage = Dimensions.navigationPage
	}
	
	if Dimensions.elementName ~= nil then
		Data.elementName = Dimensions.elementName
	end
	if Dimensions.filterPass ~= nil then
		Data.filterPass = Dimensions.filterPass
	end
	if Dimensions.conforms ~= nil then
		Data.conforms = Dimensions.conforms
	end
	if Phase ~= nil then
		Data.phase = Phase
	end
	if debugEnabled() then
		print(string.format("%s SEND increment=%d phase=%s %s", "[AXUnifiedEventCounters]", Count, Phase or "-", describe(Dimensions)))
	end
	SendAXCounterV2Module("AXUnifiedEventSent", Data, Count)
end

local function flushWindow(Window)
	-- upvalues: FFlagAXUnifiedEventCounterDebugLogs (copy), IsRunningInStudioFunction (copy), emit (copy), T (ref), debugEnabled (copy), peekPhase (copy), takePhase (copy)
	if Window.pendingFlush ~= nil then
		task.cancel(Window.pendingFlush)
		Window.pendingFlush = nil
	end
	local Buckets = Window.buckets
	local KeyCount: number = Window.keyCount
	Window.buckets = {}
	Window.keyCount = 0
	Window.waitedSeconds = 0
	
	if debugEnabled() and KeyCount > 0 then
		print(string.format("%s FLUSH %s %d key(s)", "[AXUnifiedEventCounters]", Window.label, KeyCount))
	end
	for i, Bucket in Buckets do
		local Dimensions = Bucket.dimensions
		local Count = Bucket.count
		local TakePhaseResult = nil
		
		if Window.tracksPhase then
			TakePhaseResult = takePhase(i)
		else
			TakePhaseResult = nil
		end
		emit(Dimensions, Count, TakePhaseResult)
	end
end

local function scheduleFlush(Window)
	-- upvalues: FIntAXUnifiedEventCounterIdleSeconds (copy), FFlagAXUnifiedEventCounterDebugLogs (copy), IsRunningInStudioFunction (copy), flushWindow (copy), scheduleFlush (copy), debugEnabled (copy)
	if Window.pendingFlush ~= nil then return end
	local Largest = math.max(FIntAXUnifiedEventCounterIdleSeconds, 1)
	
	if debugEnabled() and Window.waitedSeconds == 0 then
		print(string.format("%s SCHEDULE %s idle=%ds max=%ds", "[AXUnifiedEventCounters]", Window.label, Largest, Window.maxSeconds))
	end
	Window.armedAtCount = Window.recordCount
	Window.pendingFlush = task.delay(Largest, function()
		-- upvalues: Window (copy), Largest (copy), FFlagAXUnifiedEventCounterDebugLogs (upval), IsRunningInStudioFunction (upval), flushWindow (upval), scheduleFlush (upval), debugEnabled (upval)
		Window.pendingFlush = nil
		Window.waitedSeconds += Largest
		local IsRecordCountMatch = Window.recordCount == Window.armedAtCount
		
		if IsRecordCountMatch or Window.maxSeconds <= Window.waitedSeconds then
			if debugEnabled() then
				print(string.format("%s CLOSE %s after %ds (%s)", "[AXUnifiedEventCounters]", Window.label, Window.waitedSeconds, if IsRecordCountMatch then "idle" else "max"))
			end
			flushWindow(Window)
		else
			scheduleFlush(Window)
		end
	end)
end

return {
	flush = function()
		-- upvalues: flushWindow (copy), Short (copy), Long (copy)
		flushWindow(Short)
		flushWindow(Long)
	end,
	record = function(Dimensions, p1, Enabled)
		-- upvalues: NavigationOpaquePage (ref), T (ref), InvertEnumResult (copy), FFlagAXUnifiedEventStrictPayloads (copy), InvertEnumResult1 (copy), MarketplaceUnifiedAction (copy), toElementNameDimension (copy), Set (copy), emit (copy), Set1 (copy), Long (copy), Short (copy), bucketKey (copy), FFlagAXUnifiedEventCounterDebugLogs (copy), IsRunningInStudioFunction (copy), describe (copy), FIntAXUnifiedEventCounterMaxKeys (copy), flushWindow (copy), scheduleFlush (copy), toEnumName (copy), toDimensionString (copy), debugEnabled (copy), peekPhase (copy)
		local Action = Dimensions.action
		
		if Action == nil then return end
		local NavigationOpaquePage1 = Dimensions.navigationOpaquePage or Dimensions.navigationPage
		
		if NavigationOpaquePage1 ~= nil and NavigationOpaquePage1 ~= NavigationOpaquePage then
			NavigationOpaquePage = NavigationOpaquePage1
			T = {}
		end
		local Dimensions1 = {}
		local EnumName = toEnumName(Action, InvertEnumResult)
		Dimensions1.action = EnumName
		local Surface = Dimensions.surface
		local EnumName1 = toEnumName(Surface, InvertEnumResult1)
		Dimensions1.surface = EnumName1
		local NavigationPage = Dimensions.navigationPage
		Dimensions1.navigationPage = toDimensionString(NavigationPage)
		Dimensions1.elementName = if Action == MarketplaceUnifiedAction.UI_ELEMENT_CLICK then toElementNameDimension(Dimensions.elementName) else nil
		Dimensions1.filterPass = if p1 == nil then nil else tostring(p1)
		Dimensions1.conforms = if FFlagAXUnifiedEventStrictPayloads and Enabled == false then "false" else nil
		
		if Set[Action] then
			emit(Dimensions1, 1)
			
			return
		end
		local Long1 = if Set1[Action] then Long else Short
		Long1.recordCount += 1
		local BucketKeyResult = bucketKey(Dimensions1)
		local Bucket = Long1.buckets[BucketKeyResult]
		
		if Bucket == nil then
			Long1.buckets[BucketKeyResult] = { count = 1, dimensions = Dimensions1 }
			Long1.keyCount += 1
			
			if debugEnabled() then
				print(string.format("%s OPEN %s bucket (%d open) phase=%s %s", "[AXUnifiedEventCounters]", Long1.label, Long1.keyCount, if Long1.tracksPhase then peekPhase(BucketKeyResult) else "-", describe(Dimensions1)))
			end
		else
			Bucket.count += 1
		end
		if FIntAXUnifiedEventCounterMaxKeys <= Long1.keyCount then
			flushWindow(Long1)
		else
			scheduleFlush(Long1)
		end
	end
}