local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local Tbl = {
	eventName = "ExperienceParentalControlsUpsellUnexpectedContentMaturityRating",
	description = "Unexpected content maturity rating for Contextual Parental Controls upsell on play button click",
	backends = table.freeze({ "Points" }),
	lastUpdated = table.freeze({ 25, 8, 26 })
}

local function experienceParentalControlsUpsellUnexpectedContentMaturityRatingConfig()
	-- upvalues: Parent (copy), Tbl (copy)
	local Copy = table.clone(Tbl)
	Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntUnknownUpsellErrorEventHundredthsPercent
	
	return Copy
end

local Tbl1 = {
	eventName = "playButtonContextualMessageImpression",
	description = "Impressions for play button contextual message",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 5, 6 })
}

local function playButtonContextualMessageImpressionConfig()
	-- upvalues: Parent (copy), Tbl1 (copy)
	local Copy = table.clone(Tbl1)
	Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntPlayButtonContextualMessageImpressionHundredthsPercent
	
	return Copy
end

local config = {
	eventName = "unlockPlayIntent",
	throttlingPercentage = 10000,
	description = "A play press that met an unlock requirement (an upsell or a purchase) instead of launching",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 11, 15 })
}
local Frozen = table.freeze({
	ExperienceParentalControlsUpsellUnexpectedContentMaturityRating = "ExperienceParentalControlsUpsellUnexpectedContentMaturityRating",
	playButtonContextualMessageImpression = "playButtonContextualMessageImpression",
	unlockPlayIntent = "unlockPlayIntent"
})
local Frozen1 = table.freeze({ Enum.TelemetryStandardizedField.AddOsInfo })

local function sendExperienceParentalControlsUpsellUnexpectedContentMaturityRating(CustomFields)
	-- upvalues: Parent (copy), Tbl (copy), Frozen1 (copy)
	local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
	local Copy = table.clone(Tbl)
	Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntUnknownUpsellErrorEventHundredthsPercent
	LogEventFunction(Copy, {
		standardizedFields = Frozen1,
		customFields = CustomFields
	})
end

local Frozen2 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

local function sendPlayButtonContextualMessageImpression(EventContext, CustomFields)
	-- upvalues: Parent (copy), Tbl1 (copy), Frozen2 (copy)
	local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
	local Copy = table.clone(Tbl1)
	Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntPlayButtonContextualMessageImpressionHundredthsPercent
	LogEventFunction(Copy, {
		eventContext = EventContext,
		standardizedFields = Frozen2,
		customFields = CustomFields
	})
end

local Frozen3 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

local function sendUnlockPlayIntent(CustomFields)
	-- upvalues: Parent (copy), config (copy), Frozen3 (copy)
	require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config, {
		eventContext = "PlayButton",
		standardizedFields = Frozen3,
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

local Tbl2 = {
	{
		name = "contextualMessage",
		optional = false,
		types = { "string" }
	},
	{
		name = "playabilityStatus",
		optional = true,
		types = { "string" }
	},
	{
		name = "universeId",
		optional = false,
		types = { "string" }
	}
}
table.freeze(Tbl2)
local PlayButtonContextualMessageImpressionValidators = {
	Default = function(p4)
		-- upvalues: checkInterface (copy), Tbl2 (copy)
		return checkInterface(p4, Tbl2, true)
	end
}
table.freeze(PlayButtonContextualMessageImpressionValidators)

return table.freeze({
	experienceParentalControlsUpsellUnexpectedContentMaturityRatingConfig = experienceParentalControlsUpsellUnexpectedContentMaturityRatingConfig,
	sendExperienceParentalControlsUpsellUnexpectedContentMaturityRating = sendExperienceParentalControlsUpsellUnexpectedContentMaturityRating,
	playButtonContextualMessageImpressionConfig = playButtonContextualMessageImpressionConfig,
	sendPlayButtonContextualMessageImpression = sendPlayButtonContextualMessageImpression,
	playButtonContextualMessageImpressionValidators = PlayButtonContextualMessageImpressionValidators,
	sendUnlockPlayIntent = sendUnlockPlayIntent,
	eventNames = Frozen
})