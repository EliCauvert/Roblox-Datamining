local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local _ = TimeToInteractiveTracker.Parent
local EndEventModule = require(TimeToInteractiveTracker.Utilities.endEvent)
local RecordWebViewMilestonesModule = require(TimeToInteractiveTracker.Utilities.recordWebViewMilestones)
local MergeTTIEventMetadataModule = require(TimeToInteractiveTracker.Utilities.mergeTTIEventMetadata)
local GetMemoryMbModule = require(TimeToInteractiveTracker.Utilities.getMemoryMb)
local MilestoneUtilitiesModule = require(TimeToInteractiveTracker.Utilities.MilestoneUtilities)
local LogTTIDiscardModule = require(TimeToInteractiveTracker.Utilities.logTTIDiscard)
local HasNavigationCommittedModule = require(TimeToInteractiveTracker.Utilities.hasNavigationCommitted)
local MilestoneNamesModule = require(TimeToInteractiveTracker.Milestones.MilestoneNames)
local NavigationEventPrefixModule = require(TimeToInteractiveTracker.Utilities.navigationEventPrefix)

return function(p1)
	-- upvalues: MilestoneUtilitiesModule (copy), HasNavigationCommittedModule (copy), LogTTIDiscardModule (copy), MergeTTIEventMetadataModule (copy), EndEventModule (copy), GetMemoryMbModule (copy), RecordWebViewMilestonesModule (copy), NavigationEventPrefixModule (copy), MilestoneNamesModule (copy)
	local config = { clock = p1.clock, lifecycle = p1.lifecycle }
	local t = {}
	local t1 = {}
	
	local function _(p2, p3)
		-- upvalues: config (copy), t (copy), MilestoneUtilitiesModule (upval)
		local NowResult = config.clock.now()
		local Entry = t[p2]
		
		if not Entry or not Entry.startTime or not Entry.milestones then
			return nil, NowResult, 0
		end
		local LastMilestoneIndex = MilestoneUtilitiesModule.findLastMilestoneIndex(Entry.milestones, p3)
		
		if LastMilestoneIndex then
			return Entry.milestones[LastMilestoneIndex], NowResult, (NowResult - Entry.startTime) * 1000
		else
			return nil, NowResult, 0
		end
	end
	
	local _ = function(p2)
		-- upvalues: t (copy), HasNavigationCommittedModule (upval), LogTTIDiscardModule (upval)
		return function()
			-- upvalues: t (upval), HasNavigationCommittedModule (upval), LogTTIDiscardModule (upval), p2 (copy)
			local List = {}
			
			for i, value in t do
				if value.startTime ~= nil and value.isSent ~= true then
					table.insert(List, i)
				end
			end
			local t2 = {}
			
			for _, value1 in List do
				t2[value1] = HasNavigationCommittedModule(t[value1])
				t[value1] = nil
			end
			for _, value2 in List do
				if t2[value2] then
					LogTTIDiscardModule(value2, p2)
				end
			end
		end
	end
	
	local v1 = "backgrounded"
	config.lifecycle.onHide(function()
		-- upvalues: t (copy), HasNavigationCommittedModule (upval), LogTTIDiscardModule (upval), v1 (copy)
		local List = {}
		
		for i, value in t do
			if value.startTime ~= nil and value.isSent ~= true then
				table.insert(List, i)
			end
		end
		local t3 = {}
		
		for _, value1 in List do
			t3[value1] = HasNavigationCommittedModule(t[value1])
			t[value1] = nil
		end
		for _, value2 in List do
			if t3[value2] then
				LogTTIDiscardModule(value2, v1)
			end
		end
	end)
	local v2 = "joinAttempt"
	config.lifecycle.onExperienceJoin(function()
		-- upvalues: t (copy), HasNavigationCommittedModule (upval), LogTTIDiscardModule (upval), v2 (copy)
		local List = {}
		
		for i, value in t do
			if value.startTime ~= nil and value.isSent ~= true then
				table.insert(List, i)
			end
		end
		local t4 = {}
		
		for _, value1 in List do
			t4[value1] = HasNavigationCommittedModule(t[value1])
			t[value1] = nil
		end
		for _, value2 in List do
			if t4[value2] then
				LogTTIDiscardModule(value2, v2)
			end
		end
	end)
	
	return {
		getEvent = function(p3)
			-- upvalues: t (copy)
			return t[p3]
		end,
		updateMetadata = function(p3, p4)
			-- upvalues: t (copy), MergeTTIEventMetadataModule (upval)
			local Entry = t[p3]
			
			if Entry then
				Entry.metadata = MergeTTIEventMetadataModule(Entry.metadata, p4)
			end
		end,
		trackStart = function(Key, p3)
			-- upvalues: t (copy), config (copy), t4 (copy)
			local Entry = t[Key]
			local config1 = {
				startTime = config.clock.now(),
				metadata = if Entry then table.clone(Entry.metadata) else {}
			}
			
			if p3 then
				config1.metadata.coldStart = not t4[Key]
				t4[Key] = true
			end
			t[Key] = config1
		end,
		trackEnd = function(p3, p4)
			-- upvalues: EndEventModule (upval), t (copy), config (copy)
			EndEventModule(t, config, p3, p4, false)
		end,
		trackEndAtNextFrame = function(p3, p4)
			-- upvalues: EndEventModule (upval), t (copy), config (copy)
			EndEventModule(t, config, p3, p4, true)
		end,
		trackMilestone = function(p3, Name, p4)
			-- upvalues: config (copy), t (copy), GetMemoryMbModule (upval)
			local NowResult = config.clock.now()
			local Entry = t[p3]
			
			if Entry and Entry.startTime then
				local MemoryMbModule = GetMemoryMbModule()
				local config1 = {
					name = Name,
					id = if p4 then p4.id else nil,
					timestamp = NowResult,
					deltaMs = (NowResult - Entry.startTime) * 1000,
					totalMemoryMB = MemoryMbModule.totalMemoryMB,
					luaHeapMB = MemoryMbModule.luaHeapMB
				}
				local Milestones = Entry.milestones or {}
				table.insert(Milestones, config1)
				Entry.milestones = Milestones
				
				return
			end
		end,
		trackSubphase = function(p3, p4, Name)
			-- upvalues: config (copy), t (copy), MilestoneUtilitiesModule (upval)
			local NowResult = config.clock.now()
			local Entry = t[p3]
			local ScaledStartTime = nil
			local Milestone = nil
			local Timestamp = nil
			
			if Entry and Entry.startTime and Entry.milestones then
				local LastMilestoneIndex = MilestoneUtilitiesModule.findLastMilestoneIndex(Entry.milestones, p4)
				
				if LastMilestoneIndex then
					Milestone = Entry.milestones[LastMilestoneIndex]
					Timestamp = NowResult
					ScaledStartTime = (NowResult - Entry.startTime) * 1000
				else
					Milestone = nil
					Timestamp = NowResult
					ScaledStartTime = 0
				end
			else
				Milestone = nil
				Timestamp = NowResult
				ScaledStartTime = 0
			end
			if Milestone then
				local Subphases = Milestone.subphases or {}
				Milestone.subphases = Subphases
				table.insert(Subphases, {
					name = Name,
					timestamp = Timestamp,
					deltaMs = ScaledStartTime
				})
				
				return
			end
		end,
		trackRequest = function(p3, p4, Name)
			-- upvalues: config (copy), t (copy), MilestoneUtilitiesModule (upval)
			local NowResult = config.clock.now()
			local Entry = t[p3]
			local Milestone = nil
			local Timestamp = nil
			local ScaledStartTime = nil
			
			if Entry and Entry.startTime and Entry.milestones then
				local LastMilestoneIndex = MilestoneUtilitiesModule.findLastMilestoneIndex(Entry.milestones, p4)
				
				if LastMilestoneIndex then
					Milestone = Entry.milestones[LastMilestoneIndex]
					Timestamp = NowResult
					ScaledStartTime = (NowResult - Entry.startTime) * 1000
				else
					Milestone = nil
					Timestamp = NowResult
					ScaledStartTime = 0
				end
			else
				Milestone = nil
				Timestamp = NowResult
				ScaledStartTime = 0
			end
			if Milestone then
				local Requests = Milestone.requests or {}
				Milestone.requests = Requests
				table.insert(Requests, {
					name = Name,
					timestamp = Timestamp,
					deltaMs = ScaledStartTime
				})
				
				return
			end
		end,
		recordWebViewMilestones = function(p3, p4)
			-- upvalues: RecordWebViewMilestonesModule (upval), t (copy)
			RecordWebViewMilestonesModule(t, p3, p4)
		end,
		resetEvent = function(p3)
			-- upvalues: t (copy)
			local Entry = t[p3]
			
			if Entry then
				Entry.startTime = nil
				Entry.endTime = nil
				Entry.deltaMs = nil
				Entry.isSent = nil
				Entry.milestones = nil
			end
		end,
		destroyEvent = function(Key)
			-- upvalues: t (copy)
			t[Key] = nil
		end,
		discardOlderNavigationStarts = function(p3)
			-- upvalues: t (copy), NavigationEventPrefixModule (upval), HasNavigationCommittedModule (upval), LogTTIDiscardModule (upval)
			local Entry = t[p3]
			
			if Entry == nil or Entry.startTime == nil then return end
			local StartTime = Entry.startTime
			local List = {}
			local t5 = {}
			
			for i, value in t do
				if i ~= p3 and string.sub(i, 1, #NavigationEventPrefixModule) == NavigationEventPrefixModule and value.startTime ~= nil and not value.isSent and value.startTime < StartTime then
					table.insert(List, i)
					t5[i] = HasNavigationCommittedModule(value)
				end
			end
			for _, value1 in List do
				t[value1] = nil
			end
			for _, value2 in List do
				if t5[value2] then
					LogTTIDiscardModule(value2, "superseded")
				end
			end
		end,
		Milestone = MilestoneNamesModule,
		NAVIGATION_EVENT_PREFIX = NavigationEventPrefixModule
	}
end