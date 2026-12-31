local Parent = script:FindFirstAncestor("AvatarExperienceTTIPerformance").Parent
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local FFlagAXTTIEditorEnableMilestones = AvatarExperienceFlagsModule.FFlagAXTTIEditorEnableMilestones
local FFlagAXInventorySearchTTI = AvatarExperienceFlagsModule.FFlagAXInventorySearchTTI
local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
local Milestone = TimeToInteractiveTracker.Milestone
local PageGateModule = require(Parent.PageGate)
local FFlagEnablePLTPrefetchCallbacks = PageGateModule.FFlagEnablePLTPrefetchCallbacks
local TTIMetricNamesModule = require(script.Parent.TTIMetricNames)
local AvatarExperienceTTIPerformanceManagerModule = require(script.Parent.AvatarExperienceTTIPerformanceManager)
local Text = "AvatarExperience_" .. TTIMetricNamesModule.Editor.InventoryThumbnails
local Root = if FFlagAXTTIEditorEnableMilestones then AvatarExperienceTTIPerformanceManagerModule.Surface.AvatarEditor.Root else nil
local AvatarEditor = if FFlagAXInventorySearchTTI then AvatarExperienceTTIPerformanceManagerModule.Surface.AvatarEditor else nil
local InventorySearch = if AvatarEditor then AvatarEditor.InventorySearch else nil

local function _(Surface, TilesMetric, ThumbnailsMetric)
	return {
		surface = Surface,
		tilesMetric = TilesMetric,
		thumbnailsMetric = ThumbnailsMetric,
		eventName = "AvatarExperience_" .. ThumbnailsMetric
	}
end
local config = nil

if FFlagAXInventorySearchTTI then
	local InventoryThumbnails = TTIMetricNamesModule.Editor.InventoryThumbnails
	config = {
		surface = Root,
		tilesMetric = TTIMetricNamesModule.Editor.InventoryTiles,
		thumbnailsMetric = InventoryThumbnails,
		eventName = "AvatarExperience_" .. InventoryThumbnails
	}
else
	config = nil
end
local config1 = nil
if FFlagAXInventorySearchTTI then
	local InventorySearchThumbnails = TTIMetricNamesModule.Editor.InventorySearchThumbnails
	config1 = {
		surface = InventorySearch,
		tilesMetric = TTIMetricNamesModule.Editor.InventorySearchTiles,
		thumbnailsMetric = InventorySearchThumbnails,
		eventName = "AvatarExperience_" .. InventorySearchThumbnails
	}
else
	config1 = nil
end
local Session = config

local _ = function(p1)
	-- upvalues: config1 (copy), config (copy), Session (ref), TimeToInteractiveTracker (copy)
	local Config = if p1 then config1 else config
	
	if Config ~= Session then
		TimeToInteractiveTracker.destroyEvent("AvatarExperience_" .. Session.tilesMetric)
		TimeToInteractiveTracker.destroyEvent(Session.eventName)
		Session = Config
		
		return
	end
end

local Count = 0
local CustomSubphases = {
	GetUserInventoryV2Started = "GetUserInventoryV2Started",
	GetUserInventoryV2Completed = "GetUserInventoryV2Completed",
	GetUserInventoryStarted = "GetUserInventoryStarted",
	GetUserInventoryCompleted = "GetUserInventoryCompleted",
	GetOutfitsStarted = "GetOutfitsStarted",
	GetOutfitsCompleted = "GetOutfitsCompleted"
}
local Requests = {
	BatchGetOutfits = "BatchGetOutfits",
	GetRecommendedItems = "GetRecommendedItems",
	GetAvatarData = "GetAvatarData"
}

return {
	CustomSubphases = CustomSubphases,
	Requests = Requests,
	startTracking = function(p1, p2)
		-- upvalues: Count (ref), FFlagAXInventorySearchTTI (copy), config1 (copy), config (copy), Session (ref), TimeToInteractiveTracker (copy), Root (copy)
		Count += 1
		
		if not FFlagAXInventorySearchTTI then
			Root.startTracking(p1)
			
			return
		end
		local Config = if p2 then config1 else config
		
		if Config ~= Session then
			TimeToInteractiveTracker.destroyEvent("AvatarExperience_" .. Session.tilesMetric)
			TimeToInteractiveTracker.destroyEvent(Session.eventName)
			Session = Config
		end
		Session.surface.startTracking(p1)
	end,
	ensureSessionActive = function(p1, p2): boolean
		-- upvalues: FFlagAXInventorySearchTTI (copy), config1 (copy), config (copy), Session (ref), TimeToInteractiveTracker (copy), Text (copy), Root (copy), TTIMetricNamesModule (copy), Count (ref)
		if FFlagAXInventorySearchTTI then
			local Config = if p2 then config1 else config
			
			if Config ~= Session then
				TimeToInteractiveTracker.destroyEvent("AvatarExperience_" .. Session.tilesMetric)
				TimeToInteractiveTracker.destroyEvent(Session.eventName)
				Session = Config
			end
		end
		local Events = TimeToInteractiveTracker.getEvents()
		
		if Events ~= nil and Events[if FFlagAXInventorySearchTTI then Session.eventName else Text] ~= nil then
			if p1 and FFlagAXInventorySearchTTI then
				Session.surface.updateMetadata(Session.tilesMetric, p1)
				Session.surface.updateMetadata(Session.thumbnailsMetric, p1)
			elseif p1 then
				Root.updateMetadata(TTIMetricNamesModule.Editor.InventoryTiles, p1)
				Root.updateMetadata(TTIMetricNamesModule.Editor.InventoryThumbnails, p1)
			end
			return false
		else
			Count += 1
			
			if FFlagAXInventorySearchTTI then
				Session.surface.startTracking(p1)
			else
				Root.startTracking(p1)
			end
			return true
		end
	end,
	updateMetadata = function(InventoryThumbnails)
		-- upvalues: TimeToInteractiveTracker (copy), FFlagAXInventorySearchTTI (copy), Session (ref), Text (copy), Root (copy), TTIMetricNamesModule (copy)
		local Events = TimeToInteractiveTracker.getEvents()
		
		if Events == nil or Events[if FFlagAXInventorySearchTTI then Session.eventName else Text] == nil then return end
		if FFlagAXInventorySearchTTI then
			Session.surface.updateMetadata(Session.tilesMetric, InventoryThumbnails)
			Session.surface.updateMetadata(Session.thumbnailsMetric, InventoryThumbnails)
			
			return
		else
			Root.updateMetadata(TTIMetricNamesModule.Editor.InventoryTiles, InventoryThumbnails)
			Root.updateMetadata(TTIMetricNamesModule.Editor.InventoryThumbnails, InventoryThumbnails)
		end
	end,
	dropInventorySearchSession = function()
		-- upvalues: FFlagAXInventorySearchTTI (copy), Session (ref), config1 (copy), Count (ref), config (copy), TimeToInteractiveTracker (copy)
		if not FFlagAXInventorySearchTTI or Session ~= config1 then return end
		Count += 1
		
		if config ~= Session then
			TimeToInteractiveTracker.destroyEvent("AvatarExperience_" .. Session.tilesMetric)
			TimeToInteractiveTracker.destroyEvent(Session.eventName)
			Session = config
			
			return
		end
	end,
	isSessionActive = function(): boolean
		-- upvalues: TimeToInteractiveTracker (copy), FFlagAXInventorySearchTTI (copy), Session (ref), Text (copy)
		local Events = TimeToInteractiveTracker.getEvents()
		
		return Events ~= nil and Events[if FFlagAXInventorySearchTTI then Session.eventName else Text] ~= nil
	end,
	getSessionGeneration = function()
		-- upvalues: Count (ref)
		return Count
	end,
	endTilesTracking = function(p3)
		-- upvalues: TimeToInteractiveTracker (copy), FFlagAXInventorySearchTTI (copy), Session (ref), Text (copy), Root (copy), TTIMetricNamesModule (copy)
		local Events = TimeToInteractiveTracker.getEvents()
		
		if Events == nil or Events[if FFlagAXInventorySearchTTI then Session.eventName else Text] == nil then return end
		if FFlagAXInventorySearchTTI then
			Session.surface.endTracking(Session.tilesMetric, p3)
			
			return
		else
			Root.endTracking(TTIMetricNamesModule.Editor.InventoryTiles, p3)
		end
	end,
	endThumbnailsTracking = function(p4)
		-- upvalues: TimeToInteractiveTracker (copy), FFlagAXInventorySearchTTI (copy), Session (ref), Text (copy), Root (copy), TTIMetricNamesModule (copy)
		local Events = TimeToInteractiveTracker.getEvents()
		
		if Events == nil or Events[if FFlagAXInventorySearchTTI then Session.eventName else Text] == nil then return end
		if FFlagAXInventorySearchTTI then
			Session.surface.endTracking(Session.thumbnailsMetric, p4)
			
			return
		else
			Root.endTracking(TTIMetricNamesModule.Editor.InventoryThumbnails, p4)
		end
	end,
	Hooks = {
		useRenderAndMountedTracking = function()
			-- upvalues: TimeToInteractiveTracker (copy), FFlagAXInventorySearchTTI (copy), Session (ref), Text (copy)
			TimeToInteractiveTracker.Hooks.useTTIRenderAndMountedTracking(if FFlagAXInventorySearchTTI then Session.eventName else Text)
		end
	},
	L2 = {
		primaryDataStarted = function()
			-- upvalues: TimeToInteractiveTracker (copy), FFlagAXInventorySearchTTI (copy), Session (ref), Text (copy), Milestone (copy)
			local Events = TimeToInteractiveTracker.getEvents()
			
			if Events ~= nil and Events[if FFlagAXInventorySearchTTI then Session.eventName else Text] ~= nil then
				TimeToInteractiveTracker.trackMilestone(if FFlagAXInventorySearchTTI then Session.eventName else Text, Milestone.PrimaryDataStarted.Name)
				
				return
			end
		end,
		primaryDataReady = function()
			-- upvalues: TimeToInteractiveTracker (copy), FFlagAXInventorySearchTTI (copy), Session (ref), Text (copy), Milestone (copy)
			local Events = TimeToInteractiveTracker.getEvents()
			
			if Events ~= nil and Events[if FFlagAXInventorySearchTTI then Session.eventName else Text] ~= nil then
				TimeToInteractiveTracker.trackMilestone(if FFlagAXInventorySearchTTI then Session.eventName else Text, Milestone.PrimaryDataReady.Name)
				
				return
			end
		end,
		dataProcessingStarted = function()
			-- upvalues: TimeToInteractiveTracker (copy), FFlagAXInventorySearchTTI (copy), Session (ref), Text (copy), Milestone (copy)
			local Events = TimeToInteractiveTracker.getEvents()
			
			if Events ~= nil and Events[if FFlagAXInventorySearchTTI then Session.eventName else Text] ~= nil then
				TimeToInteractiveTracker.trackMilestone(if FFlagAXInventorySearchTTI then Session.eventName else Text, Milestone.DataProcessingStarted.Name)
				
				return
			end
		end,
		dataProcessingCompleted = function()
			-- upvalues: TimeToInteractiveTracker (copy), FFlagAXInventorySearchTTI (copy), Session (ref), Text (copy), Milestone (copy)
			local Events = TimeToInteractiveTracker.getEvents()
			
			if Events ~= nil and Events[if FFlagAXInventorySearchTTI then Session.eventName else Text] ~= nil then
				TimeToInteractiveTracker.trackMilestone(if FFlagAXInventorySearchTTI then Session.eventName else Text, Milestone.DataProcessingCompleted.Name)
				
				return
			end
		end,
		functionallyReady = function()
			-- upvalues: TimeToInteractiveTracker (copy), FFlagAXInventorySearchTTI (copy), Session (ref), Text (copy), Milestone (copy), FFlagEnablePLTPrefetchCallbacks (copy), PageGateModule (copy)
			local Events = TimeToInteractiveTracker.getEvents()
			
			if Events == nil or Events[if FFlagAXInventorySearchTTI then Session.eventName else Text] == nil then return end
			TimeToInteractiveTracker.trackMilestone(if FFlagAXInventorySearchTTI then Session.eventName else Text, Milestone.FunctionallyReady)
			
			if FFlagEnablePLTPrefetchCallbacks then
				PageGateModule.signal(PageGateModule.Page.AvatarEditor, PageGateModule.Milestone.FunctionallyReady)
			end
		end,
		surfaceReady = function()
			-- upvalues: TimeToInteractiveTracker (copy), FFlagAXInventorySearchTTI (copy), Session (ref), Text (copy), Milestone (copy)
			local Events = TimeToInteractiveTracker.getEvents()
			
			if Events ~= nil and Events[if FFlagAXInventorySearchTTI then Session.eventName else Text] ~= nil then
				TimeToInteractiveTracker.trackMilestone(if FFlagAXInventorySearchTTI then Session.eventName else Text, Milestone.SurfaceReady)
				
				return
			end
		end
	},
	L3 = {
		networkFetch = function()
			-- upvalues: TimeToInteractiveTracker (copy), FFlagAXInventorySearchTTI (copy), Session (ref), Text (copy), Milestone (copy)
			local Events = TimeToInteractiveTracker.getEvents()
			
			if Events ~= nil and Events[if FFlagAXInventorySearchTTI then Session.eventName else Text] ~= nil then
				TimeToInteractiveTracker.trackSubphase(if FFlagAXInventorySearchTTI then Session.eventName else Text, Milestone.PrimaryDataStarted.Name, Milestone.PrimaryDataStarted.Subphase.NetworkFetch)
				
				return
			end
		end,
		getInventoryV2Started = function()
			-- upvalues: TimeToInteractiveTracker (copy), FFlagAXInventorySearchTTI (copy), Session (ref), Text (copy), Milestone (copy), CustomSubphases (copy)
			local Events = TimeToInteractiveTracker.getEvents()
			
			if Events ~= nil and Events[if FFlagAXInventorySearchTTI then Session.eventName else Text] ~= nil then
				TimeToInteractiveTracker.trackSubphase(if FFlagAXInventorySearchTTI then Session.eventName else Text, Milestone.PrimaryDataStarted.Name, CustomSubphases.GetUserInventoryV2Started)
				
				return
			end
		end,
		getInventoryV2Completed = function()
			-- upvalues: TimeToInteractiveTracker (copy), FFlagAXInventorySearchTTI (copy), Session (ref), Text (copy), Milestone (copy), CustomSubphases (copy)
			local Events = TimeToInteractiveTracker.getEvents()
			
			if Events ~= nil and Events[if FFlagAXInventorySearchTTI then Session.eventName else Text] ~= nil then
				TimeToInteractiveTracker.trackSubphase(if FFlagAXInventorySearchTTI then Session.eventName else Text, Milestone.PrimaryDataStarted.Name, CustomSubphases.GetUserInventoryV2Completed)
				
				return
			end
		end,
		getInventoryStarted = function()
			-- upvalues: TimeToInteractiveTracker (copy), FFlagAXInventorySearchTTI (copy), Session (ref), Text (copy), Milestone (copy), CustomSubphases (copy)
			local Events = TimeToInteractiveTracker.getEvents()
			
			if Events ~= nil and Events[if FFlagAXInventorySearchTTI then Session.eventName else Text] ~= nil then
				TimeToInteractiveTracker.trackSubphase(if FFlagAXInventorySearchTTI then Session.eventName else Text, Milestone.PrimaryDataStarted.Name, CustomSubphases.GetUserInventoryStarted)
				
				return
			end
		end,
		getInventoryCompleted = function()
			-- upvalues: TimeToInteractiveTracker (copy), FFlagAXInventorySearchTTI (copy), Session (ref), Text (copy), Milestone (copy), CustomSubphases (copy)
			local Events = TimeToInteractiveTracker.getEvents()
			
			if Events ~= nil and Events[if FFlagAXInventorySearchTTI then Session.eventName else Text] ~= nil then
				TimeToInteractiveTracker.trackSubphase(if FFlagAXInventorySearchTTI then Session.eventName else Text, Milestone.PrimaryDataStarted.Name, CustomSubphases.GetUserInventoryCompleted)
				
				return
			end
		end,
		getOutfitsStarted = function()
			-- upvalues: TimeToInteractiveTracker (copy), FFlagAXInventorySearchTTI (copy), Session (ref), Text (copy), Milestone (copy), CustomSubphases (copy)
			local Events = TimeToInteractiveTracker.getEvents()
			
			if Events ~= nil and Events[if FFlagAXInventorySearchTTI then Session.eventName else Text] ~= nil then
				TimeToInteractiveTracker.trackSubphase(if FFlagAXInventorySearchTTI then Session.eventName else Text, Milestone.PrimaryDataStarted.Name, CustomSubphases.GetOutfitsStarted)
				
				return
			end
		end,
		getOutfitsCompleted = function()
			-- upvalues: TimeToInteractiveTracker (copy), FFlagAXInventorySearchTTI (copy), Session (ref), Text (copy), Milestone (copy), CustomSubphases (copy)
			local Events = TimeToInteractiveTracker.getEvents()
			
			if Events ~= nil and Events[if FFlagAXInventorySearchTTI then Session.eventName else Text] ~= nil then
				TimeToInteractiveTracker.trackSubphase(if FFlagAXInventorySearchTTI then Session.eventName else Text, Milestone.PrimaryDataStarted.Name, CustomSubphases.GetOutfitsCompleted)
				
				return
			end
		end,
		requestBatchGetOutfits = function()
			-- upvalues: TimeToInteractiveTracker (copy), FFlagAXInventorySearchTTI (copy), Session (ref), Text (copy), Milestone (copy), Requests (copy)
			local Events = TimeToInteractiveTracker.getEvents()
			
			if Events ~= nil and Events[if FFlagAXInventorySearchTTI then Session.eventName else Text] ~= nil then
				TimeToInteractiveTracker.trackRequest(if FFlagAXInventorySearchTTI then Session.eventName else Text, Milestone.PrimaryDataReady.Name, Requests.BatchGetOutfits)
				
				return
			end
		end,
		requestGetRecommendedItems = function()
			-- upvalues: TimeToInteractiveTracker (copy), FFlagAXInventorySearchTTI (copy), Session (ref), Text (copy), Milestone (copy), Requests (copy)
			local Events = TimeToInteractiveTracker.getEvents()
			
			if Events ~= nil and Events[if FFlagAXInventorySearchTTI then Session.eventName else Text] ~= nil then
				TimeToInteractiveTracker.trackRequest(if FFlagAXInventorySearchTTI then Session.eventName else Text, Milestone.PrimaryDataReady.Name, Requests.GetRecommendedItems)
				
				return
			end
		end,
		requestGetAvatarData = function()
			-- upvalues: TimeToInteractiveTracker (copy), FFlagAXInventorySearchTTI (copy), Session (ref), Text (copy), Milestone (copy), Requests (copy)
			local Events = TimeToInteractiveTracker.getEvents()
			
			if Events ~= nil and Events[if FFlagAXInventorySearchTTI then Session.eventName else Text] ~= nil then
				TimeToInteractiveTracker.trackRequest(if FFlagAXInventorySearchTTI then Session.eventName else Text, Milestone.PrimaryDataReady.Name, Requests.GetAvatarData)
				
				return
			end
		end
	}
}