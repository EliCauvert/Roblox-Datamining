local Parent = script:FindFirstAncestor("AvatarExperienceTTIPerformance").Parent
local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
local FFlagAXTTIEditorEnableMilestones = require(Parent.AvatarExperienceFlags).FFlagAXTTIEditorEnableMilestones
local FFlagAXInventorySearchTTI = require(Parent.AvatarExperienceFlags).FFlagAXInventorySearchTTI
local TTIMetricNamesModule = require(script.Parent.TTIMetricNames)

local function _(Text, p1): string
	local Text1 = "AvatarExperience_" .. Text
	
	if p1 then
		Text1 ..= "_Percieved"
	end
	return Text1
end

local _ = function(p1, p2)
	-- upvalues: TimeToInteractiveTracker (copy)
	if p2 then
		TimeToInteractiveTracker.updateMetadata(p1, p2)
	end
end

local _ = function(p1): boolean
	-- upvalues: TimeToInteractiveTracker (copy)
	local Events = TimeToInteractiveTracker.getEvents()
	
	return Events ~= nil and Events[p1] ~= nil
end

local function createSurface(EventNames, p1)
	-- upvalues: TimeToInteractiveTracker (copy)
	local function batchStart(p2, p3)
		-- upvalues: EventNames (copy), p1 (copy), TimeToInteractiveTracker (upval)
		for _, eventName in EventNames do
			local Text = "AvatarExperience_" .. eventName
			
			if p2 then
				Text ..= "_Percieved"
			end
			if p1 then
				TimeToInteractiveTracker.trackStart(Text, true)
			else
				TimeToInteractiveTracker.trackStart(Text)
			end
			if p3 then
				TimeToInteractiveTracker.updateMetadata(Text, p3)
			end
		end
	end
	
	local function _(Text, p4, p5)
		-- upvalues: TimeToInteractiveTracker (upval)
		local Text1 = "AvatarExperience_" .. Text
		
		if p4 then
			Text1 ..= "_Percieved"
		end
		if p4 then
			local Events = TimeToInteractiveTracker.getEvents()
			
			if Events == nil or Events[Text1] == nil then return end
		end
		if p5 then
			TimeToInteractiveTracker.updateMetadata(Text1, p5)
		end
		TimeToInteractiveTracker.trackEnd(Text1, if p4 then { cleanupAfterSend = false } else nil)
	end
	
	return {
		eventNames = EventNames,
		startTracking = function(p4)
			-- upvalues: batchStart (copy)
			batchStart(false, p4)
		end,
		startPerceivedTracking = function(p4)
			-- upvalues: batchStart (copy)
			batchStart(true, p4)
		end,
		endTracking = function(Text, p4)
			-- upvalues: TimeToInteractiveTracker (upval)
			local Text1 = "AvatarExperience_" .. Text
			
			if p4 then
				TimeToInteractiveTracker.updateMetadata(Text1, p4)
			end
			TimeToInteractiveTracker.trackEnd(Text1, nil)
		end,
		endPerceivedTracking = function(Text, p4)
			-- upvalues: TimeToInteractiveTracker (upval)
			local Text1 = ("AvatarExperience_" .. Text) .. "_Percieved"
			local Events = TimeToInteractiveTracker.getEvents()
			
			if Events == nil or Events[Text1] == nil then return end
			if p4 then
				TimeToInteractiveTracker.updateMetadata(Text1, p4)
			end
			TimeToInteractiveTracker.trackEnd(Text1, nil)
		end,
		updateMetadata = function(Text, p4)
			-- upvalues: TimeToInteractiveTracker (upval)
			local Text1 = "AvatarExperience_" .. Text
			
			if p4 then
				TimeToInteractiveTracker.updateMetadata(Text1, p4)
			end
		end,
		trackMilestone = function(Text, p4, p5)
			-- upvalues: TimeToInteractiveTracker (upval)
			TimeToInteractiveTracker.trackMilestone("AvatarExperience_" .. Text, p4, p5)
		end,
		trackSubphase = function(Text, p4, p5)
			-- upvalues: TimeToInteractiveTracker (upval)
			TimeToInteractiveTracker.trackSubphase("AvatarExperience_" .. Text, p4, p5)
		end,
		trackRequest = function(Text, p4, p5)
			-- upvalues: TimeToInteractiveTracker (upval)
			TimeToInteractiveTracker.trackRequest("AvatarExperience_" .. Text, p4, p5)
		end
	}
end

return {
	Surface = {
		Marketplace = {
			Root = createSurface({
				TTIMetricNamesModule.Marketplace.OrganicTiles,
				TTIMetricNamesModule.Marketplace.OrganicThumbnails,
				TTIMetricNamesModule.Marketplace.WidgetTiles,
				TTIMetricNamesModule.Marketplace.WidgetThumbnails
			})
		},
		AvatarEditor = if FFlagAXTTIEditorEnableMilestones then {
			Root = createSurface({
				TTIMetricNamesModule.Editor.InventoryTiles,
				TTIMetricNamesModule.Editor.InventoryThumbnails
			}, true),
			InventorySearch = if FFlagAXInventorySearchTTI then createSurface({
				TTIMetricNamesModule.Editor.InventorySearchTiles,
				TTIMetricNamesModule.Editor.InventorySearchThumbnails
			}, true) else nil
		} else nil
	},
	Milestone = TimeToInteractiveTracker.Milestone,
	TTIMetricNames = TTIMetricNamesModule
}