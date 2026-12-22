local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local Tbl = {
	eventName = "gamePlayIntent",
	description = "Fires when the user clicks on a Play Button",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 2, 4 })
}

local function gamePlayIntentConfig()
	-- upvalues: Parent (copy), Tbl (copy)
	local Copy = table.clone(Tbl)
	Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppGamePlayIntentEventThrottlingHundredthsPercent
	
	return Copy
end

local Tbl1 = {
	eventName = "invalidPlayIntent",
	description = "Fires when the user clicks on a Play Button that is in an invalid state to play (i.e. Loading)",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 3, 18 })
}

local function invalidPlayIntentConfig()
	-- upvalues: Parent (copy), Tbl1 (copy)
	local Copy = table.clone(Tbl1)
	Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppInvalidPlayIntentThrottlingHundredthsPercent
	
	return Copy
end

local Tbl2 = {
	eventName = "playButtonLoadingDuration",
	description = "Fires when a mounted Play Button leaves the Loading state.",
	backends = table.freeze({ "EventIngest", "Points" }),
	lastUpdated = table.freeze({ 26, 5, 12 })
}

local function playButtonLoadingDurationConfig()
	-- upvalues: Parent (copy), Tbl2 (copy)
	local Copy = table.clone(Tbl2)
	Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppPlayButtonLoadingDurationTelemetryThrottleHundredthsPercent
	
	return Copy
end

local Frozen = table.freeze({
	gamePlayIntent = "gamePlayIntent",
	invalidPlayIntent = "invalidPlayIntent",
	playButtonLoadingDuration = "playButtonLoadingDuration"
})
local Frozen1 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})
local Frozen2 = table.freeze({
	actionType = true,
	appliedFilters = true,
	contentType = true,
	conversationId = true,
	feedRowNumber = true,
	friendId = true,
	gameSetTargetId = true,
	gameSetTypeId = true,
	heroUnitId = true,
	interactionUuid = true,
	joinAttemptId = true,
	launchData = true,
	linkId = true,
	linkStatus = true,
	linkType = true,
	loadSource = true,
	mobileAdvertisingId = true,
	nativeAdData = true,
	pageName = true,
	placeId = true,
	positionInRow = true,
	referralSource = true,
	rootPlaceId = true,
	rowNumber = true,
	rowOnPage = true,
	sortEntryIndex = true,
	sortIndex = true,
	sortSubId = true,
	tileType = true,
	topicDataPosition = true,
	universeId = true
})

local function sendGamePlayIntent(EventContext, CustomFields, InteractionUuid, p1)
	-- upvalues: Frozen2 (copy), Parent (copy), Tbl (copy), Frozen1 (copy)
	local CustomFields1 = {}
	
	for i, value in { p1 or {}, CustomFields } do
		for i1, value1 in value do
			if i1 ~= "analyticsData" and (i == 1 or Frozen2[i1]) then
				CustomFields1[i1] = value1
			end
		end
	end
	if CustomFields.actionType == nil then
		CustomFields1.actionType = "PlayButtonClick"
	end
	if CustomFields.contentType == nil then
		CustomFields1.contentType = "Game"
	end
	if CustomFields.interactionUuid == nil then
		CustomFields1.interactionUuid = InteractionUuid
	end
	local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
	local Copy = table.clone(Tbl)
	Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppGamePlayIntentEventThrottlingHundredthsPercent
	LogEventFunction(Copy, {
		eventContext = EventContext,
		standardizedFields = Frozen1,
		customFields = CustomFields1,
		legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
	})
end

local Frozen3 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

local function sendInvalidPlayIntent(EventContext, CustomFields)
	-- upvalues: Parent (copy), Tbl1 (copy), Frozen3 (copy)
	local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
	local Copy = table.clone(Tbl1)
	Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppInvalidPlayIntentThrottlingHundredthsPercent
	LogEventFunction(Copy, {
		eventContext = EventContext,
		standardizedFields = Frozen3,
		customFields = CustomFields
	})
end

local Frozen4 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

local function sendPlayButtonLoadingDuration(EventContext, CustomFields)
	-- upvalues: Parent (copy), Tbl2 (copy), Frozen4 (copy)
	local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
	local Copy = table.clone(Tbl2)
	Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppPlayButtonLoadingDurationTelemetryThrottleHundredthsPercent
	LogEventFunction(Copy, {
		eventContext = EventContext,
		standardizedFields = Frozen4,
		customFields = CustomFields
	})
end

local function _(p2, ValueType)
	local ValueType1 = typeof(p2)
	
	if ValueType1 ~= ValueType then
		return false, `{ValueType} expected, got {ValueType1}`
	elseif ValueType1 == "number" and p2 ~= p2 then
		return false, "unexpected NaN value"
	else
		return true, nil
	end
end

local function checkValue(p2, p3)
	if p2 == nil and p3.optional then
		return true, nil
	end
	local Flag = false
	local v1 = "bad type for union"
	
	if #p3.types == 1 then
		local Type = p3.types[1]
		local ValueType = typeof(p2)
		local Flag1 = nil
		local ExpectedName = nil
		
		if ValueType == Type then
			if ValueType == "number" and p2 ~= p2 then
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
		for _, _type in p3.types do
			local ValueType = typeof(p2)
			local IsNotNumber = nil
			
			if ValueType == _type then
				IsNotNumber = ValueType ~= "number" or p2 == p2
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
	
	if p3.optional then
		return v2, `(optional) {v1 or ""}`
	else
		return v2, v1
	end
end

local function checkInterface(List, List1, p4)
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
	if p4 then
		for i in List do
			if not t[i] then
				return false, string.format("[interface] unexpected field %q", i)
			end
		end
	end
	return true, nil
end

local Tbl3 = {
	{
		name = "actionType",
		optional = true,
		types = { "string" }
	},
	{
		name = "analyticsData",
		optional = true,
		types = { "table" }
	},
	{
		name = "appliedFilters",
		optional = true,
		types = { "string" }
	},
	{
		name = "feedRowNumber",
		optional = true,
		types = { "number" }
	},
	{
		name = "gameSetTargetId",
		optional = true,
		types = { "number" }
	},
	{
		name = "gameSetTypeId",
		optional = true,
		types = { "string" }
	},
	{
		name = "heroUnitId",
		optional = true,
		types = { "string" }
	},
	{
		name = "launchData",
		optional = true,
		types = { "string" }
	},
	{
		name = "loadSource",
		optional = true,
		types = { "string" }
	},
	{
		name = "nativeAdData",
		optional = true,
		types = { "string" }
	},
	{ name = "pageName", optional = true, types = { "string" } },
	{ name = "placeId", optional = false, types = { "string" } },
	{
		name = "positionInRow",
		optional = true,
		types = { "number" }
	},
	{
		name = "referralSource",
		optional = true,
		types = { "string" }
	},
	{
		name = "rootPlaceId",
		optional = false,
		types = { "number" }
	},
	{
		name = "rowNumber",
		optional = true,
		types = { "number" }
	},
	{
		name = "sortEntryIndex",
		optional = false,
		types = { "string" }
	},
	{
		name = "sortIndex",
		optional = false,
		types = { "string" }
	},
	{
		name = "sortSubId",
		optional = true,
		types = { "string" }
	},
	{
		name = "tileType",
		optional = false,
		types = { "string" }
	},
	{
		name = "topicDataPosition",
		optional = true,
		types = { "number" }
	},
	{
		name = "universeId",
		optional = false,
		types = { "string" }
	}
}
table.freeze(Tbl3)

local function validateGamePlayIntentExperienceTile(p5)
	-- upvalues: checkInterface (copy), Tbl3 (copy)
	return checkInterface(p5, Tbl3, true)
end

local Tbl4 = {
	{
		name = "actionType",
		optional = true,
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
		name = "nativeAdData",
		optional = true,
		types = { "string" }
	},
	{ name = "pageName", optional = true, types = { "string" } },
	{ name = "placeId", optional = false, types = { "string" } },
	{
		name = "referralSource",
		optional = false,
		types = { "string" }
	},
	{
		name = "rootPlaceId",
		optional = false,
		types = { "number" }
	},
	{
		name = "sortEntryIndex",
		optional = false,
		types = { "string" }
	},
	{
		name = "sortIndex",
		optional = false,
		types = { "string" }
	},
	{
		name = "tileType",
		optional = false,
		types = { "string" }
	},
	{
		name = "topicDataPosition",
		optional = true,
		types = { "number" }
	},
	{
		name = "universeId",
		optional = false,
		types = { "string" }
	}
}
table.freeze(Tbl4)

local function validateGamePlayIntentHoldToPlayLauncher(p5)
	-- upvalues: checkInterface (copy), Tbl4 (copy)
	return checkInterface(p5, Tbl4, true)
end

local Tbl5 = {
	{
		name = "actionType",
		optional = true,
		types = { "string" }
	},
	{
		name = "launchData",
		optional = true,
		types = { "string" }
	},
	{
		name = "nativeAdData",
		optional = true,
		types = { "string" }
	},
	{ name = "pageName", optional = true, types = { "string" } },
	{
		name = "placeId",
		optional = false,
		types = { "string", "number" }
	},
	{
		name = "referralSource",
		optional = true,
		types = { "string" }
	},
	{
		name = "rootPlaceId",
		optional = false,
		types = { "number", "string" }
	},
	{ name = "tileType", optional = true, types = { "string" } },
	{
		name = "universeId",
		optional = false,
		types = { "string" }
	}
}
table.freeze(Tbl5)

local function validateGamePlayIntentPlayButton(p5)
	-- upvalues: checkInterface (copy), Tbl5 (copy)
	return checkInterface(p5, Tbl5, true)
end

local Tbl6 = {
	{
		name = "actionType",
		optional = true,
		types = { "string" }
	},
	{
		name = "feedRowNumber",
		optional = true,
		types = { "number" }
	},
	{
		name = "gameSetTypeId",
		optional = false,
		types = { "string" }
	},
	{
		name = "launchData",
		optional = true,
		types = { "string" }
	},
	{
		name = "nativeAdData",
		optional = true,
		types = { "string" }
	},
	{ name = "pageName", optional = true, types = { "string" } },
	{ name = "placeId", optional = false, types = { "string" } },
	{
		name = "positionInRow",
		optional = true,
		types = { "number" }
	},
	{
		name = "rootPlaceId",
		optional = false,
		types = { "number" }
	},
	{
		name = "rowNumber",
		optional = true,
		types = { "number" }
	},
	{
		name = "rowOnPage",
		optional = true,
		types = { "number" }
	},
	{
		name = "sortEntryIndex",
		optional = false,
		types = { "string" }
	},
	{
		name = "sortIndex",
		optional = false,
		types = { "string" }
	},
	{
		name = "tileType",
		optional = false,
		types = { "string" }
	},
	{
		name = "topicDataPosition",
		optional = true,
		types = { "number" }
	},
	{
		name = "universeId",
		optional = false,
		types = { "string" }
	}
}
table.freeze(Tbl6)
local GamePlayIntentValidators = {
	ExperienceTile = validateGamePlayIntentExperienceTile,
	HoldToPlayLauncher = validateGamePlayIntentHoldToPlayLauncher,
	InstantPlay = validateGamePlayIntentExperienceTile,
	PlayButton = validateGamePlayIntentPlayButton,
	SearchExperienceTile = function(p5)
		-- upvalues: checkInterface (copy), Tbl6 (copy)
		return checkInterface(p5, Tbl6, true)
	end
}
table.freeze(GamePlayIntentValidators)
local Tbl7 = {
	{ name = "pageName", optional = true, types = { "string" } },
	{
		name = "playButtonState",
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
table.freeze(Tbl7)
local InvalidPlayIntentValidators = {
	Default = function(p5)
		-- upvalues: checkInterface (copy), Tbl7 (copy)
		return checkInterface(p5, Tbl7, true)
	end
}
table.freeze(InvalidPlayIntentValidators)
local Tbl8 = {
	{
		name = "durationMs",
		optional = false,
		types = { "number" }
	},
	{
		name = "endPlayButtonState",
		optional = true,
		types = { "string" }
	},
	{
		name = "endPlayabilityStatus",
		optional = true,
		types = { "string" }
	},
	{
		name = "endReason",
		optional = false,
		types = { "string" }
	},
	{ name = "pageName", optional = true, types = { "string" } },
	{
		name = "universeId",
		optional = false,
		types = { "string" }
	}
}
table.freeze(Tbl8)
local PlayButtonLoadingDurationValidators = {
	Default = function(p5)
		-- upvalues: checkInterface (copy), Tbl8 (copy)
		return checkInterface(p5, Tbl8, true)
	end
}
table.freeze(PlayButtonLoadingDurationValidators)

return table.freeze({
	gamePlayIntentConfig = gamePlayIntentConfig,
	sendGamePlayIntent = sendGamePlayIntent,
	gamePlayIntentValidators = GamePlayIntentValidators,
	invalidPlayIntentConfig = invalidPlayIntentConfig,
	sendInvalidPlayIntent = sendInvalidPlayIntent,
	invalidPlayIntentValidators = InvalidPlayIntentValidators,
	playButtonLoadingDurationConfig = playButtonLoadingDurationConfig,
	sendPlayButtonLoadingDuration = sendPlayButtonLoadingDuration,
	playButtonLoadingDurationValidators = PlayButtonLoadingDurationValidators,
	eventNames = Frozen
})