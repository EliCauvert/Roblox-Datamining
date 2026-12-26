-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local _ = require(script:FindFirstAncestor("SduiSharedContent").Parent.SduiCoreSystem)

local function isScalar(p1): boolean --[[ Line: 11 | Recovered 4 calls inlined by the compiler ]]
	local ValueType = typeof(p1)
	
	return ValueType == "string" or (ValueType == "number" or ValueType == "boolean")
end

local function mergeScalars(p1, ActionParams, p2)
	-- upvalues: isScalar (copy)
	if ActionParams == nil then return end
	for i, ActionParam in ActionParams do
		if not p2 or not p2[i] then
			if isScalar(ActionParam) then
				p1[i] = ActionParam
			end
		end
	end
end

local Set = { eventName = true, eventFields = true }

return function(p3, p4, p5)
	-- upvalues: mergeScalars (copy), Set (copy), isScalar (copy)
	local ActionParams = p3 and p3.actionParams or nil
	
	if ActionParams == nil then return end
	local EventName = ActionParams.eventName
	
	if typeof(EventName) ~= "string" or EventName == "" then return end
	local T = {}
	local AncestorAnalyticsData = p4.ancestorAnalyticsData
	
	if AncestorAnalyticsData ~= nil then
		for i, Value in AncestorAnalyticsData do
			if isScalar(Value) then
				T[i] = Value
			end
		end
	end
	local AnalyticsData = p4.analyticsData
	
	if AnalyticsData ~= nil then
		for i, Value in AnalyticsData do
			if isScalar(Value) then
				T[i] = Value
			end
		end
	end
	mergeScalars(T, ActionParams, Set)
	local EventFields = ActionParams.eventFields
	
	if typeof(EventFields) == "table" and EventFields ~= nil then
		for i, EventField in EventFields do
			if isScalar(EventField) then
				T[i] = EventField
			end
		end
	end
	p5.dependencies.eventIngest:sendEventDeferred(p5.appPage, EventName, T)
end