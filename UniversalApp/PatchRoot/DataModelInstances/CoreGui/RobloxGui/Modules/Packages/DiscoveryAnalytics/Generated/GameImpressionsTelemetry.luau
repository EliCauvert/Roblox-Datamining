local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local Tbl = {
	eventName = "gameImpressions",
	description = "Fires when game tiles become visible to the user",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 2, 4 })
}

local function gameImpressionsConfig()
	-- upvalues: Parent (copy), Tbl (copy)
	local Copy = table.clone(Tbl)
	Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppGameImpressionsEventThrottlingHundredthsPercent
	
	return Copy
end

local Tbl1 = {
	eventName = "gameImpressionsShadow",
	description = "Shadow traffic for gameImpressions event recovery percentage",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 3, 4 })
}

local function gameImpressionsShadowConfig()
	-- upvalues: Parent (copy), Tbl1 (copy)
	local Copy = table.clone(Tbl1)
	Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppGameImpressionsShadowThrottlingHundredthsPercent
	
	return Copy
end

local Frozen = table.freeze({
	gameImpressions = "gameImpressions",
	gameImpressionsShadow = "gameImpressionsShadow"
})
local Frozen1 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

local function sendGameImpressions(EventContext, CustomFields, InteractionUuid, p1)
	-- upvalues: Parent (copy), Tbl (copy), Frozen1 (copy)
	local CustomFields1 = {}
	
	for _, value in { p1 or {}, CustomFields } do
		for i, value1 in value do
			if i ~= "analyticsData" then
				CustomFields1[i] = value1
			end
		end
	end
	if CustomFields.contentType == nil then
		CustomFields1.contentType = "Game"
	end
	if CustomFields.interactionUuid == nil then
		CustomFields1.interactionUuid = InteractionUuid
	end
	local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
	local Copy = table.clone(Tbl)
	Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppGameImpressionsEventThrottlingHundredthsPercent
	LogEventFunction(Copy, {
		eventContext = EventContext,
		standardizedFields = Frozen1,
		customFields = CustomFields1,
		legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
	})
end

local Frozen2 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

local function sendGameImpressionsShadow(EventContext, CustomFields, InteractionUuid, p2)
	-- upvalues: Parent (copy), Tbl1 (copy), Frozen2 (copy)
	local CustomFields1 = {}
	
	for _, value in { p2 or {}, CustomFields } do
		for i, value1 in value do
			if i ~= "analyticsData" then
				CustomFields1[i] = value1
			end
		end
	end
	if CustomFields.contentType == nil then
		CustomFields1.contentType = "Game"
	end
	if CustomFields.interactionUuid == nil then
		CustomFields1.interactionUuid = InteractionUuid
	end
	local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
	local Copy = table.clone(Tbl1)
	Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppGameImpressionsShadowThrottlingHundredthsPercent
	LogEventFunction(Copy, {
		eventContext = EventContext,
		standardizedFields = Frozen2,
		customFields = CustomFields1,
		legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
	})
end

local function _(p3, ValueType)
	local ValueType1 = typeof(p3)
	
	if ValueType1 ~= ValueType then
		return false, `{ValueType} expected, got {ValueType1}`
	elseif ValueType1 == "number" and p3 ~= p3 then
		return false, "unexpected NaN value"
	else
		return true, nil
	end
end

local function checkValue(p3, p4)
	if p3 == nil and p4.optional then
		return true, nil
	end
	local Flag = false
	local v1 = "bad type for union"
	
	if #p4.types == 1 then
		local Type = p4.types[1]
		local ValueType = typeof(p3)
		local Flag1 = nil
		local ExpectedName = nil
		
		if ValueType == Type then
			if ValueType == "number" and p3 ~= p3 then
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
		for _, _type in p4.types do
			local ValueType = typeof(p3)
			local IsNotNumber = nil
			
			if ValueType == _type then
				IsNotNumber = ValueType ~= "number" or p3 == p3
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
	
	if p4.optional then
		return v2, `(optional) {v1 or ""}`
	else
		return v2, v1
	end
end

local function checkInterface(List, List1, p5)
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
	if p5 then
		for i in List do
			if not t[i] then
				return false, string.format("[interface] unexpected field %q", i)
			end
		end
	end
	return true, nil
end

local function validateGameImpressionsHome(p6)
	-- upvalues: Parent (copy), checkInterface (copy)
	return checkInterface(p6, {
		{
			name = "absPositions",
			optional = false,
			types = { "string" }
		},
		{ name = "adFlags", optional = true, types = { "string" } },
		{ name = "adIds", optional = true, types = { "string" } },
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
			name = "componentType",
			optional = true,
			types = { "string" }
		},
		{
			name = "contentType",
			optional = true,
			types = { "string" }
		},
		{
			name = "footerLocalizationKeys",
			optional = true,
			types = { "string" }
		},
		{
			name = "footerTextLiterals",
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
			name = "hasSponsoredContent",
			optional = true,
			types = { "boolean" }
		},
		{
			name = "interactionUuid",
			optional = true,
			types = { "string" }
		},
		{
			name = "loadSource",
			optional = true,
			types = { "string" }
		},
		{ name = "locale", optional = false, types = { "string" } },
		{
			name = "mobileAdvertisingId",
			optional = true,
			types = { "string" },
			enabled = require(Parent.DiscoveryAnalytics.DiscoveryAnalyticsPatches).GameImpressionsMobileAdsId()
		},
		{ name = "pageId", optional = true, types = { "string" } },
		{
			name = "positionsInRows",
			optional = true,
			types = { "string" }
		},
		{
			name = "rootPlaceIds",
			optional = false,
			types = { "string" }
		},
		{ name = "rows", optional = true, types = { "string" } },
		{
			name = "rowsOnPage",
			optional = true,
			types = { "string" }
		},
		{ name = "sortPos", optional = false, types = { "number" } },
		{
			name = "sortSubId",
			optional = true,
			types = { "string" }
		},
		{
			name = "thumbnailAssetIds",
			optional = true,
			types = { "string" }
		},
		{
			name = "thumbnailListIds",
			optional = true,
			types = { "string" }
		},
		{
			name = "tileBadgeContexts",
			optional = true,
			types = { "string" }
		},
		{
			name = "tileTypes",
			optional = true,
			types = { "string" }
		},
		{
			name = "topicDataPositions",
			optional = false,
			types = { "string" }
		},
		{
			name = "universeIds",
			optional = false,
			types = { "string" }
		},
		{
			name = "videoIsMoment_arr",
			optional = true,
			types = { "string" }
		},
		{
			name = "videoThumbnailAssetIds",
			optional = true,
			types = { "string" }
		}
	}, true)
end

local function validateGameImpressionsDeeplink(p6)
	-- upvalues: Parent (copy), checkInterface (copy)
	return checkInterface(p6, {
		{
			name = "absPositions",
			optional = false,
			types = { "string" }
		},
		{ name = "adFlags", optional = true, types = { "string" } },
		{ name = "adIds", optional = true, types = { "string" } },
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
			name = "footerLocalizationKeys",
			optional = true,
			types = { "string" }
		},
		{
			name = "footerTextLiterals",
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
			name = "hasSponsoredContent",
			optional = true,
			types = { "boolean" }
		},
		{
			name = "interactionUuid",
			optional = true,
			types = { "string" }
		},
		{ name = "locale", optional = false, types = { "string" } },
		{
			name = "mobileAdvertisingId",
			optional = true,
			types = { "string" },
			enabled = require(Parent.DiscoveryAnalytics.DiscoveryAnalyticsPatches).GameImpressionsMobileAdsId()
		},
		{ name = "pageId", optional = true, types = { "string" } },
		{
			name = "rootPlaceIds",
			optional = false,
			types = { "string" }
		},
		{
			name = "seeAllFlag",
			optional = false,
			types = { "number" }
		},
		{
			name = "thumbnailAssetIds",
			optional = true,
			types = { "string" }
		},
		{
			name = "thumbnailListIds",
			optional = true,
			types = { "string" }
		},
		{
			name = "tileBadgeContexts",
			optional = true,
			types = { "string" }
		},
		{
			name = "tileTypes",
			optional = true,
			types = { "string" }
		},
		{
			name = "topicDataPositions",
			optional = false,
			types = { "string" }
		},
		{
			name = "universeIds",
			optional = false,
			types = { "string" }
		},
		{
			name = "videoIsMoment_arr",
			optional = true,
			types = { "string" }
		},
		{
			name = "videoThumbnailAssetIds",
			optional = true,
			types = { "string" }
		}
	}, true)
end

local Tbl2 = {
	{
		name = "absPositions",
		optional = false,
		types = { "string" }
	},
	{
		name = "contentType",
		optional = true,
		types = { "string" }
	},
	{
		name = "hasSponsoredContent",
		optional = true,
		types = { "boolean" }
	},
	{
		name = "interactionUuid",
		optional = true,
		types = { "string" }
	},
	{ name = "locale", optional = true, types = { "string" } },
	{
		name = "positionsInRows",
		optional = true,
		types = { "string" }
	},
	{
		name = "rootPlaceIds",
		optional = false,
		types = { "string" }
	},
	{ name = "rows", optional = false, types = { "string" } },
	{
		name = "rowsOnPage",
		optional = false,
		types = { "string" }
	},
	{
		name = "tileBadgeContexts",
		optional = true,
		types = { "string" }
	},
	{
		name = "topicDataPositions",
		optional = false,
		types = { "string" }
	},
	{
		name = "universeIds",
		optional = false,
		types = { "string" }
	}
}
table.freeze(Tbl2)
local GameImpressionsValidators = {
	Campaign = validateGameImpressionsHome,
	Deeplink = validateGameImpressionsDeeplink,
	Games = validateGameImpressionsHome,
	Home = validateGameImpressionsHome,
	InExpHistoryPage = function(p6)
		-- upvalues: checkInterface (copy), Tbl2 (copy)
		return checkInterface(p6, Tbl2, true)
	end,
	SduiLandingPage = validateGameImpressionsHome,
	SearchLandingPage = function(p6)
		-- upvalues: Parent (copy), checkInterface (copy)
		return checkInterface(p6, {
			{
				name = "absPositions",
				optional = false,
				types = { "string" }
			},
			{ name = "adFlags", optional = true, types = { "string" } },
			{ name = "adIds", optional = true, types = { "string" } },
			{
				name = "componentType",
				optional = true,
				types = { "string" }
			},
			{
				name = "contentType",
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
				name = "hasSponsoredContent",
				optional = true,
				types = { "boolean" }
			},
			{
				name = "interactionUuid",
				optional = true,
				types = { "string" }
			},
			{ name = "locale", optional = true, types = { "string" } },
			{
				name = "mobileAdvertisingId",
				optional = true,
				types = { "string" },
				enabled = require(Parent.DiscoveryAnalytics.DiscoveryAnalyticsPatches).GameImpressionsMobileAdsId()
			},
			{
				name = "positionsInRows",
				optional = true,
				types = { "string" }
			},
			{
				name = "rootPlaceIds",
				optional = false,
				types = { "string" }
			},
			{ name = "rows", optional = true, types = { "string" } },
			{
				name = "rowsOnPage",
				optional = true,
				types = { "string" }
			},
			{ name = "sortPos", optional = false, types = { "number" } },
			{
				name = "thumbnailAssetIds",
				optional = true,
				types = { "string" }
			},
			{
				name = "thumbnailListIds",
				optional = true,
				types = { "string" }
			},
			{
				name = "tileBadgeContexts",
				optional = true,
				types = { "string" }
			},
			{
				name = "tileTypes",
				optional = true,
				types = { "string" }
			},
			{
				name = "topicDataPositions",
				optional = false,
				types = { "string" }
			},
			{
				name = "universeIds",
				optional = false,
				types = { "string" }
			},
			{
				name = "videoIsMoment_arr",
				optional = true,
				types = { "string" }
			},
			{
				name = "videoThumbnailAssetIds",
				optional = true,
				types = { "string" }
			}
		}, true)
	end,
	SearchPage = function(p6)
		-- upvalues: Parent (copy), checkInterface (copy)
		return checkInterface(p6, {
			{
				name = "absPositions",
				optional = false,
				types = { "string" }
			},
			{ name = "adFlags", optional = true, types = { "string" } },
			{ name = "adIds", optional = true, types = { "string" } },
			{
				name = "analyticsData",
				optional = true,
				types = { "table" }
			},
			{
				name = "componentType",
				optional = true,
				types = { "string" }
			},
			{
				name = "contentType",
				optional = true,
				types = { "string" }
			},
			{
				name = "emphasisFlag",
				optional = false,
				types = { "number" }
			},
			{
				name = "footerLocalizationKeys",
				optional = true,
				types = { "string" }
			},
			{
				name = "footerTextLiterals",
				optional = true,
				types = { "string" }
			},
			{
				name = "gameSetTypeId",
				optional = true,
				types = { "string" }
			},
			{
				name = "hasSponsoredContent",
				optional = true,
				types = { "boolean" }
			},
			{
				name = "interactionUuid",
				optional = true,
				types = { "string" }
			},
			{ name = "locale", optional = true, types = { "string" } },
			{
				name = "mobileAdvertisingId",
				optional = true,
				types = { "string" },
				enabled = require(Parent.DiscoveryAnalytics.DiscoveryAnalyticsPatches).GameImpressionsMobileAdsId()
			},
			{
				name = "positionsInRows",
				optional = true,
				types = { "string" }
			},
			{
				name = "rootPlaceIds",
				optional = false,
				types = { "string" }
			},
			{ name = "rows", optional = true, types = { "string" } },
			{
				name = "rowsOnPage",
				optional = true,
				types = { "string" }
			},
			{
				name = "searchUuid",
				optional = false,
				types = { "string" }
			},
			{
				name = "seeAllFlag",
				optional = false,
				types = { "number" }
			},
			{ name = "sortPos", optional = true, types = { "number" } },
			{
				name = "thumbnailAssetIds",
				optional = true,
				types = { "string" }
			},
			{
				name = "thumbnailListIds",
				optional = true,
				types = { "string" }
			},
			{
				name = "tileBadgeContexts",
				optional = true,
				types = { "string" }
			},
			{
				name = "tileTypes",
				optional = true,
				types = { "string" }
			},
			{
				name = "topicDataPositions",
				optional = false,
				types = { "string" }
			},
			{
				name = "universeIds",
				optional = false,
				types = { "string" }
			},
			{
				name = "videoIsMoment_arr",
				optional = true,
				types = { "string" }
			}
		}, true)
	end,
	recommended = function(p6)
		-- upvalues: Parent (copy), checkInterface (copy)
		return checkInterface(p6, {
			{
				name = "absPositions",
				optional = false,
				types = { "string" }
			},
			{ name = "adFlags", optional = true, types = { "string" } },
			{ name = "adIds", optional = true, types = { "string" } },
			{
				name = "contentType",
				optional = true,
				types = { "string" }
			},
			{
				name = "hasSponsoredContent",
				optional = true,
				types = { "boolean" }
			},
			{
				name = "interactionUuid",
				optional = true,
				types = { "string" }
			},
			{ name = "locale", optional = true, types = { "string" } },
			{
				name = "mobileAdvertisingId",
				optional = true,
				types = { "string" },
				enabled = require(Parent.DiscoveryAnalytics.DiscoveryAnalyticsPatches).GameImpressionsMobileAdsId()
			},
			{ name = "refId", optional = false, types = { "string" } },
			{
				name = "rootPlaceIds",
				optional = false,
				types = { "string" }
			},
			{
				name = "tileBadgeContexts",
				optional = true,
				types = { "string" }
			},
			{
				name = "tileTypes",
				optional = true,
				types = { "string" }
			},
			{
				name = "topicDataPositions",
				optional = false,
				types = { "string" }
			},
			{
				name = "universeIds",
				optional = false,
				types = { "string" }
			}
		}, true)
	end
}
table.freeze(GameImpressionsValidators)

return table.freeze({
	gameImpressionsConfig = gameImpressionsConfig,
	sendGameImpressions = sendGameImpressions,
	gameImpressionsValidators = GameImpressionsValidators,
	gameImpressionsShadowConfig = gameImpressionsShadowConfig,
	sendGameImpressionsShadow = sendGameImpressionsShadow,
	eventNames = Frozen
})