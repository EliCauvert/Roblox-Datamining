local Parent = script:FindFirstAncestor("GameTile").Parent
local Discovery_NotInterestedMissingAppPage = {
	eventName = "Discovery_NotInterestedMissingAppPage",
	description = "Counter for Not Interested Missing App Page",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 25, 8, 14 })
}
local Discovery_NotInterestedUserSignalFailed = {
	eventName = "Discovery_NotInterestedUserSignalFailed",
	description = "Counter for Not Interested User Signal Failed",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 25, 8, 14 })
}
local Tbl = {
	eventName = "notInterestedFeedbackFormAction",
	description = "User has taken an action with the Not Interested Feedback Form",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 25, 10, 22 })
}

local function notInterestedFeedbackFormActionConfig()
	-- upvalues: Parent (copy), Tbl (copy)
	local Copy = table.clone(Tbl)
	Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntNotInterestedFeedbackFormActionThrottleHundredthsPercent
	
	return Copy
end

local Frozen = table.freeze({
	Discovery_NotInterestedMissingAppPage = "Discovery_NotInterestedMissingAppPage",
	Discovery_NotInterestedUserSignalFailed = "Discovery_NotInterestedUserSignalFailed",
	notInterestedFeedbackFormAction = "notInterestedFeedbackFormAction"
})

local function sendDiscovery_NotInterestedMissingAppPage()
	-- upvalues: Parent (copy), Discovery_NotInterestedMissingAppPage (copy)
	require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(Discovery_NotInterestedMissingAppPage, nil, 1)
end

local function sendDiscovery_NotInterestedUserSignalFailed()
	-- upvalues: Parent (copy), Discovery_NotInterestedUserSignalFailed (copy)
	require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(Discovery_NotInterestedUserSignalFailed, nil, 1)
end

local Frozen1 = table.freeze({ Enum.TelemetryStandardizedField.AddSessionInfo })

local function sendNotInterestedFeedbackFormAction(EventContext, CustomFields)
	-- upvalues: Parent (copy), Tbl (copy), Frozen1 (copy)
	local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
	local Copy = table.clone(Tbl)
	Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntNotInterestedFeedbackFormActionThrottleHundredthsPercent
	LogEventFunction(Copy, {
		eventContext = EventContext,
		standardizedFields = Frozen1,
		customFields = CustomFields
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

local Tbl1 = {
	{
		name = "actionType",
		optional = false,
		types = { "string" }
	},
	{ name = "sortId", optional = true, types = { "string" } },
	{
		name = "universeId",
		optional = false,
		types = { "string" }
	}
}
table.freeze(Tbl1)
local NotInterestedFeedbackFormActionValidators = {
	Default = function(p4)
		-- upvalues: checkInterface (copy), Tbl1 (copy)
		return checkInterface(p4, Tbl1, true)
	end
}
table.freeze(NotInterestedFeedbackFormActionValidators)

return table.freeze({
	Discovery_NotInterestedMissingAppPage = Discovery_NotInterestedMissingAppPage,
	sendDiscovery_NotInterestedMissingAppPage = sendDiscovery_NotInterestedMissingAppPage,
	Discovery_NotInterestedUserSignalFailed = Discovery_NotInterestedUserSignalFailed,
	sendDiscovery_NotInterestedUserSignalFailed = sendDiscovery_NotInterestedUserSignalFailed,
	notInterestedFeedbackFormActionConfig = notInterestedFeedbackFormActionConfig,
	sendNotInterestedFeedbackFormAction = sendNotInterestedFeedbackFormAction,
	notInterestedFeedbackFormActionValidators = NotInterestedFeedbackFormActionValidators,
	eventNames = Frozen
})