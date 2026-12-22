local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local Tbl = {
	eventName = "gameDetailReferral",
	description = "Fires when the user navigates to game details",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 2, 4 })
}

local function gameDetailReferralConfig()
	-- upvalues: Parent (copy), Tbl (copy)
	local Copy = table.clone(Tbl)
	Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppGameDetailReferralEventThrottlingHundredthsPercent
	
	return Copy
end

local Frozen = table.freeze({ gameDetailReferral = "gameDetailReferral" })
local Frozen1 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

local function sendGameDetailReferral(EventContext, CustomFields, InteractionUuid, p1)
	-- upvalues: Parent (copy), Tbl (copy), Frozen1 (copy)
	local CustomFields1 = {}
	
	for _, value in { p1 or {}, CustomFields } do
		for i, value1 in value do
			if i ~= "analyticsData" then
				CustomFields1[i] = value1
			end
		end
	end
	if CustomFields.actionType == nil then
		CustomFields1.actionType = "OpenGameDetails"
	end
	if CustomFields.contentType == nil then
		CustomFields1.contentType = "Game"
	end
	if CustomFields.interactionUuid == nil then
		CustomFields1.interactionUuid = InteractionUuid
	end
	local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
	local Copy = table.clone(Tbl)
	Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppGameDetailReferralEventThrottlingHundredthsPercent
	LogEventFunction(Copy, {
		eventContext = EventContext,
		standardizedFields = Frozen1,
		customFields = CustomFields1,
		legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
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

local Tbl1 = {
	{
		name = "absolutePosition",
		optional = true,
		types = { "number" }
	},
	{
		name = "actionType",
		optional = true,
		types = { "string" }
	},
	{ name = "ad", optional = true, types = { "string" } },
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
		name = "contentType",
		optional = true,
		types = { "string" }
	},
	{
		name = "conversationId",
		optional = true,
		types = { "number" }
	},
	{ name = "friendId", optional = true, types = { "string" } },
	{
		name = "fromWhere",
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
		optional = true,
		types = { "string" }
	},
	{
		name = "heroUnitId",
		optional = true,
		types = { "string" }
	},
	{
		name = "interactionUuid",
		optional = true,
		types = { "string" }
	},
	{ name = "isAd", optional = true, types = { "boolean" } },
	{ name = "isSdui", optional = true, types = { "boolean" } },
	{
		name = "loadSource",
		optional = true,
		types = { "string" }
	},
	{ name = "locale", optional = true, types = { "string" } },
	{
		name = "nativeAdData",
		optional = true,
		types = { "string" }
	},
	{
		name = "navigationUniverseId",
		optional = true,
		types = { "string" }
	},
	{ name = "pg", optional = false, types = { "string" } },
	{
		name = "pid",
		optional = true,
		types = { "number", "string" }
	},
	{ name = "pos", optional = true, types = { "number" } },
	{ name = "position", optional = true, types = { "number" } },
	{
		name = "positionInRow",
		optional = true,
		types = { "number" }
	},
	{ name = "refId", optional = true, types = { "string" } },
	{
		name = "refSongId",
		optional = true,
		types = { "string" }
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
		name = "seeAllFlag",
		optional = true,
		types = { "number" }
	},
	{
		name = "shareLinkId",
		optional = true,
		types = { "string" }
	},
	{
		name = "shareLinkType",
		optional = true,
		types = { "string" }
	},
	{ name = "sortPos", optional = true, types = { "number" } },
	{
		name = "sortSubId",
		optional = true,
		types = { "string" }
	},
	{ name = "src", optional = true, types = { "string" } },
	{ name = "tileType", optional = true, types = { "string" } },
	{ name = "tis", optional = true, types = { "number" } },
	{
		name = "topicDataPosition",
		optional = true,
		types = { "number" }
	},
	{
		name = "universeId",
		optional = false,
		types = { "string", "number" }
	}
}
table.freeze(Tbl1)
local GameDetailReferralValidators = {
	GameDetail = function(p5)
		-- upvalues: checkInterface (copy), Tbl1 (copy)
		return checkInterface(p5, Tbl1, true)
	end
}
table.freeze(GameDetailReferralValidators)

return table.freeze({
	gameDetailReferralConfig = gameDetailReferralConfig,
	sendGameDetailReferral = sendGameDetailReferral,
	gameDetailReferralValidators = GameDetailReferralValidators,
	eventNames = Frozen
})