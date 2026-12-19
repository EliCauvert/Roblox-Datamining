local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local config = { eventName = true, eventFields = true }

local function _(p1): boolean
	local ValueType = typeof(p1)
	
	return ValueType == "string" or (ValueType == "number" or ValueType == "boolean")
end

local function mergeScalars(p1, ActionParams, p2)
	if ActionParams == nil then return end
	for i, actionParam in ActionParams do
		if not p2 or not p2[i] then
			local ValueType = typeof(actionParam)
			
			if ValueType == "string" or (ValueType == "number" or ValueType == "boolean") then
				p1[i] = actionParam
			end
		end
	end
end

return {
	handle = function(p3, p4, p5, _, p6)
		-- upvalues: Parent (copy), mergeScalars (copy), config (copy)
		local CustomAnalyticsEventAnalyticsModule = require(Parent.ServerConfiguredEvents.CustomAnalyticsEventAnalytics)
		local EventName = p3.eventName
		
		if typeof(EventName) ~= "string" or EventName == "" then return end
		local t = {}
		local AncestorAnalyticsData = p4.ancestorAnalyticsData
		
		if AncestorAnalyticsData ~= nil then
			for i, value in AncestorAnalyticsData do
				local ValueType = typeof(value)
				
				if ValueType == "string" or (ValueType == "number" or ValueType == "boolean") then
					t[i] = value
				end
			end
		end
		local AnalyticsData = p4.analyticsData
		
		if AnalyticsData ~= nil then
			for i1, value1 in AnalyticsData do
				local ValueType = typeof(value1)
				
				if ValueType == "string" or (ValueType == "number" or ValueType == "boolean") then
					t[i1] = value1
				end
			end
		end
		mergeScalars(t, p6.actionParams, config)
		local EventFields = p3.eventFields
		
		if typeof(EventFields) == "table" and EventFields ~= nil then
			for i2, eventField in EventFields do
				local ValueType = typeof(eventField)
				
				if ValueType == "string" or (ValueType == "number" or ValueType == "boolean") then
					t[i2] = eventField
				end
			end
		end
		CustomAnalyticsEventAnalyticsModule.logCustomAnalyticsEvent(EventName, p5.appPage, t)
	end
}