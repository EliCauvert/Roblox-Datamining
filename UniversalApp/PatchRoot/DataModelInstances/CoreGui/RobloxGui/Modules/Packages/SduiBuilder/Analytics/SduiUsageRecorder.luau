local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local DelayWhileActiveModule = require(Parent.AppLifecycle.delayWhileActive)
local SduiUsageAnalyticsModule = require(SduiBuilder.Analytics.SduiUsageAnalytics)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local SduiBuilderUsageRecorder = require(Parent.Host.HostScope).declare("SduiBuilder.usageRecorder", function()
	return {
		flushScheduled = false,
		isTypeSamplingEnabledRolled = nil,
		isParameterSamplingEnabledRolled = nil,
		accumulatorsByPage = {},
		globalSeenByPage = {},
		templatesSeenByPage = {}
	}
end)

local function getOrCreateAccumulator(p1, Key)
	-- upvalues: SduiBuilderUsageRecorder (copy)
	local AccumulatorsByPageEntry = SduiBuilderUsageRecorder.get().accumulatorsByPage[p1]
	
	if not AccumulatorsByPageEntry then
		AccumulatorsByPageEntry = {}
		SduiBuilderUsageRecorder.get().accumulatorsByPage[p1] = AccumulatorsByPageEntry
	end
	local AccumulatorsByPageEntry1 = AccumulatorsByPageEntry[Key]
	
	if AccumulatorsByPageEntry1 then
		return AccumulatorsByPageEntry1
	else
		local config = {
			hasRecorded = false,
			types = {},
			props = {},
			actionTypes = {},
			actionParameters = {}
		}
		AccumulatorsByPageEntry[Key] = config
		
		return config
	end
end

local function getOrCreateGlobalSeen(Page, Version)
	-- upvalues: SduiBuilderUsageRecorder (copy)
	local GlobalSeenByPageEntry = SduiBuilderUsageRecorder.get().globalSeenByPage[Page]
	
	if not GlobalSeenByPageEntry then
		GlobalSeenByPageEntry = {}
		SduiBuilderUsageRecorder.get().globalSeenByPage[Page] = GlobalSeenByPageEntry
	end
	local GlobalSeenByPageEntry1 = GlobalSeenByPageEntry[Version]
	
	if GlobalSeenByPageEntry1 then
		return GlobalSeenByPageEntry1
	else
		local config = {
			types = {},
			props = {},
			actionTypes = {},
			actionParameters = {}
		}
		GlobalSeenByPageEntry[Version] = config
		
		return config
	end
end

local function deltaAndCommit(ActionParameters, ActionParameters1)
	local t = {}
	
	for i, _ in ActionParameters do
		if not ActionParameters1[i] then
			t[i] = true
			ActionParameters1[i] = true
		end
	end
	return t
end

local function flushPageVersion(Page, Version)
	-- upvalues: SduiBuilderUsageRecorder (copy), getOrCreateGlobalSeen (copy), deltaAndCommit (copy), SduiUsageAnalyticsModule (copy)
	local AccumulatorsByPageEntry = SduiBuilderUsageRecorder.get().accumulatorsByPage[Page]
	local AccumulatorsByPageEntry1 = AccumulatorsByPageEntry and AccumulatorsByPageEntry[Version]
	
	if not AccumulatorsByPageEntry1 or not AccumulatorsByPageEntry1.hasRecorded then return end
	local OrCreateGlobalSeen = getOrCreateGlobalSeen(Page, Version)
	local DeltaAndCommitResult = deltaAndCommit(AccumulatorsByPageEntry1.types, OrCreateGlobalSeen.types)
	local DeltaAndCommitResult1 = deltaAndCommit(AccumulatorsByPageEntry1.props, OrCreateGlobalSeen.props)
	local DeltaAndCommitResult2 = deltaAndCommit(AccumulatorsByPageEntry1.actionTypes, OrCreateGlobalSeen.actionTypes)
	local DeltaAndCommitResult3 = deltaAndCommit(AccumulatorsByPageEntry1.actionParameters, OrCreateGlobalSeen.actionParameters)
	AccumulatorsByPageEntry[Version] = nil
	
	if next(AccumulatorsByPageEntry) == nil then
		SduiBuilderUsageRecorder.get().accumulatorsByPage[Page] = nil
	end
	if next(DeltaAndCommitResult) ~= nil or next(DeltaAndCommitResult2) ~= nil then
		SduiUsageAnalyticsModule.sendTypeUsageEvent({
			page = Page,
			version = Version,
			componentTypes = DeltaAndCommitResult,
			actionTypes = DeltaAndCommitResult2
		})
	end
	if next(DeltaAndCommitResult1) ~= nil or next(DeltaAndCommitResult3) ~= nil then
		SduiUsageAnalyticsModule.sendParameterUsageEvent({
			page = Page,
			version = Version,
			props = DeltaAndCommitResult1,
			actionParameters = DeltaAndCommitResult3
		})
	end
end

local function flushAll()
	-- upvalues: SduiBuilderUsageRecorder (copy), flushPageVersion (copy)
	local List = {}
	
	for Page, value in SduiBuilderUsageRecorder.get().accumulatorsByPage do
		for Version, _ in value do
			table.insert(List, { page = Page, version = Version })
		end
	end
	for _, value1 in List do
		flushPageVersion(value1.page, value1.version)
	end
end

return {
	recordComponentType = function(p1, p2, p3)
		-- upvalues: SduiBuilderUsageRecorder (copy), HostFlagsModule (copy), getOrCreateAccumulator (copy)
		local GetResult = SduiBuilderUsageRecorder.get()
		
		if GetResult.isTypeSamplingEnabledRolled == nil then
			GetResult.isTypeSamplingEnabledRolled = math.random(10000) <= HostFlagsModule().FIntDiscoverySduiTypeUsageHundredthsPercent
		end
		if not GetResult.isTypeSamplingEnabledRolled or not p3 then return end
		local OrCreateAccumulator = getOrCreateAccumulator(p1, p2)
		
		if not OrCreateAccumulator.types[p3] then
			OrCreateAccumulator.types[p3] = true
			OrCreateAccumulator.hasRecorded = true
		end
	end,
	recordProp = function(p1, p2, p3, p4)
		-- upvalues: SduiBuilderUsageRecorder (copy), HostFlagsModule (copy), getOrCreateAccumulator (copy)
		local GetResult = SduiBuilderUsageRecorder.get()
		
		if GetResult.isParameterSamplingEnabledRolled == nil then
			GetResult.isParameterSamplingEnabledRolled = math.random(10000) <= HostFlagsModule().FIntDiscoverySduiParamUsageHundredthsPercent
		end
		if not GetResult.isParameterSamplingEnabledRolled or not p3 or not p4 then return end
		local OrCreateAccumulator = getOrCreateAccumulator(p1, p2)
		local Text: string = `{p3}.{p4}`
		
		if not OrCreateAccumulator.props[Text] then
			OrCreateAccumulator.props[Text] = true
			OrCreateAccumulator.hasRecorded = true
		end
	end,
	recordActionType = function(p1, p2, p3)
		-- upvalues: SduiBuilderUsageRecorder (copy), HostFlagsModule (copy), getOrCreateAccumulator (copy)
		local GetResult = SduiBuilderUsageRecorder.get()
		
		if GetResult.isTypeSamplingEnabledRolled == nil then
			GetResult.isTypeSamplingEnabledRolled = math.random(10000) <= HostFlagsModule().FIntDiscoverySduiTypeUsageHundredthsPercent
		end
		if not GetResult.isTypeSamplingEnabledRolled or not p3 then return end
		local OrCreateAccumulator = getOrCreateAccumulator(p1, p2)
		
		if not OrCreateAccumulator.actionTypes[p3] then
			OrCreateAccumulator.actionTypes[p3] = true
			OrCreateAccumulator.hasRecorded = true
		end
	end,
	recordActionParameter = function(p1, p2, p3, p4)
		-- upvalues: SduiBuilderUsageRecorder (copy), HostFlagsModule (copy), getOrCreateAccumulator (copy)
		local GetResult = SduiBuilderUsageRecorder.get()
		
		if GetResult.isParameterSamplingEnabledRolled == nil then
			GetResult.isParameterSamplingEnabledRolled = math.random(10000) <= HostFlagsModule().FIntDiscoverySduiParamUsageHundredthsPercent
		end
		if not GetResult.isParameterSamplingEnabledRolled or not p3 or not p4 then return end
		local OrCreateAccumulator = getOrCreateAccumulator(p1, p2)
		local Text: string = `{p3}.{p4}`
		
		if not OrCreateAccumulator.actionParameters[Text] then
			OrCreateAccumulator.actionParameters[Text] = true
			OrCreateAccumulator.hasRecorded = true
		end
	end,
	scheduleFlush = function()
		-- upvalues: SduiBuilderUsageRecorder (copy), DelayWhileActiveModule (copy), flushAll (copy)
		local GetResult = SduiBuilderUsageRecorder.get()
		
		if not GetResult.flushScheduled then
			GetResult.flushScheduled = true
			DelayWhileActiveModule(1, function()
				-- upvalues: GetResult (copy), flushAll (upval)
				GetResult.flushScheduled = false
				flushAll()
			end)
			
			return
		end
	end,
	isTypeSamplingEnabled = function()
		-- upvalues: SduiBuilderUsageRecorder (copy), HostFlagsModule (copy)
		local GetResult = SduiBuilderUsageRecorder.get()
		
		if GetResult.isTypeSamplingEnabledRolled == nil then
			GetResult.isTypeSamplingEnabledRolled = math.random(10000) <= HostFlagsModule().FIntDiscoverySduiTypeUsageHundredthsPercent
		end
		return GetResult.isTypeSamplingEnabledRolled
	end,
	isParameterSamplingEnabled = function()
		-- upvalues: SduiBuilderUsageRecorder (copy), HostFlagsModule (copy)
		local GetResult = SduiBuilderUsageRecorder.get()
		
		if GetResult.isParameterSamplingEnabledRolled == nil then
			GetResult.isParameterSamplingEnabledRolled = math.random(10000) <= HostFlagsModule().FIntDiscoverySduiParamUsageHundredthsPercent
		end
		return GetResult.isParameterSamplingEnabledRolled
	end,
	templatesSeenFor = function(Key)
		-- upvalues: SduiBuilderUsageRecorder (copy), HostFlagsModule (copy)
		local GetResult = SduiBuilderUsageRecorder.get()
		
		if GetResult.isTypeSamplingEnabledRolled == nil then
			GetResult.isTypeSamplingEnabledRolled = math.random(10000) <= HostFlagsModule().FIntDiscoverySduiTypeUsageHundredthsPercent
		end
		if not GetResult.isTypeSamplingEnabledRolled then
			local GetResult1 = SduiBuilderUsageRecorder.get()
			
			if GetResult1.isParameterSamplingEnabledRolled == nil then
				GetResult1.isParameterSamplingEnabledRolled = math.random(10000) <= HostFlagsModule().FIntDiscoverySduiParamUsageHundredthsPercent
			end
			if not GetResult1.isParameterSamplingEnabledRolled then
				return nil
			end
		end
		local TemplatesSeenByPage = SduiBuilderUsageRecorder.get().templatesSeenByPage
		local TemplatesSeenByPageEntry = TemplatesSeenByPage[Key]
		
		if not TemplatesSeenByPageEntry then
			TemplatesSeenByPageEntry = setmetatable({}, { __mode = "k" })
			TemplatesSeenByPage[Key] = TemplatesSeenByPageEntry
		end
		return TemplatesSeenByPageEntry
	end
}