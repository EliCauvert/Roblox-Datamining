local Parent = script:FindFirstAncestor("GameFilters").Parent
local config = {
	eventName = "filterImpressions",
	throttlingPercentage = 10000,
	description = "Fires when game filter pills are impressed (SDUI FilterPillsCarousel)",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 11, 12 })
}
local Frozen = table.freeze({ filterImpressions = "filterImpressions" })
local Frozen1 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

local function sendFilterImpressions(EventContext, CustomFields)
	-- upvalues: Parent (copy), config (copy), Frozen1 (copy)
	require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config, {
		eventContext = EventContext,
		standardizedFields = Frozen1,
		customFields = CustomFields,
		legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
	})
end

local function _(p1, ValueType)
	local ValueType1 = typeof(p1)
	
	if ValueType1 ~= ValueType then
		return false, `{ValueType} expected, got {ValueType1}`
	elseif ValueType1 == "number" and p1 ~= p1 then
		return false, "unexpected NaN value"
	else
		return true, nil
	end
end

local function checkValue(p1, p2)
	if p1 == nil and p2.optional then
		return true, nil
	end
	local Flag = false
	local v1 = "bad type for union"
	
	if #p2.types == 1 then
		local Type = p2.types[1]
		local ValueType = typeof(p1)
		local Flag1 = nil
		local ExpectedName = nil
		
		if ValueType == Type then
			if ValueType == "number" and p1 ~= p1 then
				Flag1 = false
				ExpectedName = "unexpected NaN value"
			else
				Flag1 = true
				ExpectedName = nil
			end
		else
			Flag1 = false
			ExpectedName = `{Type} expected, got {ValueType}`
		end
		Flag = Flag1
		v1 = ExpectedName
	else
		for _, _type in p2.types do
			local ValueType = typeof(p1)
			local IsNotNumber = nil
			
			if ValueType == _type then
				IsNotNumber = ValueType ~= "number" or p1 == p1
			else
				IsNotNumber = false
				local _: string = `{_type} expected, got {ValueType}`
			end
			if IsNotNumber then
				Flag = true
				break
			end
		end
	end
	if Flag then
		return true, nil
	end
	local v2 = false
	
	if p2.optional then
		return v2, `(optional) {v1 or ""}`
	else
		return v2, v1
	end
end

local function checkInterface(List, List1, p3)
	-- upvalues: checkValue (copy)
	if typeof(List) ~= "table" then
		return false, `table expected, got {typeof(List)}`
	end
	local t = {}
	local CheckValueResult2 = nil
	
	for i, value in List1 do
		local IsNotEnabled = value.enabled == false
		
		if not IsNotEnabled then
			t[value.name] = true
			local CheckValueResult
			CheckValueResult, CheckValueResult2 = checkValue(List[value.name], value)
			IsNotEnabled = CheckValueResult
		end
		if not IsNotEnabled then
			return false, `[interface] bad value for {value.name}:\n\t{CheckValueResult2 or ""}`
		end
	end
	if p3 then
		for i in List do
			if not t[i] then
				return false, string.format("[interface] unexpected field %q", i)
			end
		end
	end
	return true, nil
end

local Tbl = {
	{
		name = "absPositions",
		optional = false,
		types = { "string" }
	},
	{
		name = "filterIds",
		optional = false,
		types = { "string" }
	},
	{
		name = "gameSetTargetId",
		optional = true,
		types = { "number" }
	},
	{
		name = "gameSetTypeId",
		optional = false,
		types = { "string" }
	},
	{
		name = "selectedOptionContextTags",
		optional = true,
		types = { "string" }
	},
	{
		name = "selectedOptionIds",
		optional = false,
		types = { "string" }
	},
	{ name = "sortPos", optional = false, types = { "number" } }
}
table.freeze(Tbl)
local FilterImpressionsValidators = {
	Games = function(p4)
		-- upvalues: checkInterface (copy), Tbl (copy)
		return checkInterface(p4, Tbl, true)
	end
}
table.freeze(FilterImpressionsValidators)

return table.freeze({
	sendFilterImpressions = sendFilterImpressions,
	filterImpressionsValidators = FilterImpressionsValidators,
	eventNames = Frozen
})