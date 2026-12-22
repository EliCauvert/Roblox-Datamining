local Parent = script:FindFirstAncestor("ServerConfiguredEvents").Parent
local Tbl = {
	eventName = "itemImpressions",
	description = "Fires when items become visible to the user, primarily through SDUI",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 2, 4 })
}

local function itemImpressionsConfig()
	-- upvalues: Parent (copy), Tbl (copy)
	local Copy = table.clone(Tbl)
	Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppItemImpressionsEventThrottlingHundredthsPercent
	
	return Copy
end

local Tbl1 = {
	eventName = "itemImpressionsShadow",
	description = "Shadow traffic for itemImpressions event recovery percentage",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 3, 4 })
}

local function itemImpressionsShadowConfig()
	-- upvalues: Parent (copy), Tbl1 (copy)
	local Copy = table.clone(Tbl1)
	Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppItemImpressionsShadowThrottlingHundredthsPercent
	
	return Copy
end

local Frozen = table.freeze({
	itemImpressions = "itemImpressions",
	itemImpressionsShadow = "itemImpressionsShadow"
})
local Frozen1 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

local function sendItemImpressions(EventContext, p1, p2)
	-- upvalues: Parent (copy), Tbl (copy), Frozen1 (copy)
	local CustomFields = {}
	
	for _, value in { p2 or {}, p1 } do
		for i, value1 in value do
			if i ~= "analyticsData" then
				CustomFields[i] = value1
			end
		end
	end
	local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
	local Copy = table.clone(Tbl)
	Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppItemImpressionsEventThrottlingHundredthsPercent
	LogEventFunction(Copy, {
		eventContext = EventContext,
		standardizedFields = Frozen1,
		customFields = CustomFields,
		legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
	})
end

local Frozen2 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

local function sendItemImpressionsShadow(EventContext, p3, p4)
	-- upvalues: Parent (copy), Tbl1 (copy), Frozen2 (copy)
	local CustomFields = {}
	
	for _, value in { p4 or {}, p3 } do
		for i, value1 in value do
			if i ~= "analyticsData" then
				CustomFields[i] = value1
			end
		end
	end
	local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
	local Copy = table.clone(Tbl1)
	Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppItemImpressionsShadowThrottlingHundredthsPercent
	LogEventFunction(Copy, {
		eventContext = EventContext,
		standardizedFields = Frozen2,
		customFields = CustomFields,
		legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
	})
end

local function _(p5, ValueType)
	local ValueType1 = typeof(p5)
	
	if ValueType1 ~= ValueType then
		return false, `{ValueType} expected, got {ValueType1}`
	elseif ValueType1 == "number" and p5 ~= p5 then
		return false, "unexpected NaN value"
	else
		return true, nil
	end
end

local function checkValue(p5, p6)
	if p5 == nil and p6.optional then
		return true, nil
	end
	local Flag = false
	local v1 = "bad type for union"
	
	if #p6.types == 1 then
		local Type = p6.types[1]
		local ValueType = typeof(p5)
		local Flag1 = nil
		local ExpectedName = nil
		
		if ValueType == Type then
			if ValueType == "number" and p5 ~= p5 then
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
		for _, _type in p6.types do
			local ValueType = typeof(p5)
			local IsNotNumber = nil
			
			if ValueType == _type then
				IsNotNumber = ValueType ~= "number" or p5 == p5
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
	
	if p6.optional then
		return v2, `(optional) {v1 or ""}`
	else
		return v2, v1
	end
end

local function checkInterface(List, List1, p7)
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
	if p7 then
		for i in List do
			if not t[i] then
				return false, string.format("[interface] unexpected field %q", i)
			end
		end
	end
	return true, nil
end

local function checkAll(p8, List)
	local v3 = nil
	for _, value in List do
		local v4
		v4, v51 = value(p8)
		
		if not v4 then
			return false, v3 or ""
		end
	end
	return true, nil
end

local function checkAny(p9, List)
	for _, value in List do
		if value(p9) then
			return true, nil
		end
	end
	return false, "bad type for union"
end

local Tbl2 = {
	{
		name = "collectionId",
		optional = false,
		types = { "string", "number" }
	},
	{
		name = "collectionIdStr",
		optional = true,
		types = { "string" }
	}
}
table.freeze(Tbl2)

local function validateItemImpressionsCollectionIdWithId(p10)
	-- upvalues: checkInterface (copy), Tbl2 (copy)
	return checkInterface(p10, Tbl2, false)
end

local Tbl3 = {
	{
		name = "collectionId",
		optional = true,
		types = { "string", "number" }
	},
	{
		name = "collectionIdStr",
		optional = false,
		types = { "string" }
	}
}
table.freeze(Tbl3)

local function validateItemImpressionsCollectionIdWithStr(p10)
	-- upvalues: checkInterface (copy), Tbl3 (copy)
	return checkInterface(p10, Tbl3, false)
end

local function validateItemImpressionsCollectionId(p10)
	-- upvalues: checkAny (copy), validateItemImpressionsCollectionIdWithId (copy), validateItemImpressionsCollectionIdWithStr (copy)
	return checkAny(p10, {
		validateItemImpressionsCollectionIdWithId,
		validateItemImpressionsCollectionIdWithStr
	})
end

local Tbl4 = {
	{
		name = "collectionPosition",
		optional = false,
		types = { "number" }
	},
	{
		name = "contentType",
		optional = false,
		types = { "string" }
	},
	{
		name = "feedRowNumbers",
		optional = true,
		types = { "string" }
	},
	{
		name = "interactionUuid",
		optional = true,
		types = { "string" }
	},
	{ name = "itemIds", optional = false, types = { "string" } },
	{
		name = "itemPositions",
		optional = false,
		types = { "string" }
	},
	{
		name = "positionsInRow",
		optional = true,
		types = { "string" }
	},
	{
		name = "positionsInTopic",
		optional = true,
		types = { "string" }
	},
	{
		name = "rowNumbers",
		optional = true,
		types = { "string" }
	},
	{
		name = "totalNumberOfItems",
		optional = false,
		types = { "number" }
	}
}
table.freeze(Tbl4)

local function validateItemImpressionsBaseFields(p10)
	-- upvalues: checkInterface (copy), Tbl4 (copy)
	return checkInterface(p10, Tbl4, false)
end

local function validateItemImpressionsBase(p10)
	-- upvalues: checkAll (copy), validateItemImpressionsCollectionId (copy), validateItemImpressionsBaseFields (copy)
	return checkAll(p10, {
		validateItemImpressionsCollectionId,
		validateItemImpressionsBaseFields
	})
end

local Tbl5 = {
	{
		name = "collectionPosition",
		optional = false,
		types = { "number" }
	},
	{
		name = "contentType",
		optional = false,
		types = { "string" }
	},
	{
		name = "feedRowNumbers",
		optional = true,
		types = { "string" }
	},
	{
		name = "interactionUuid",
		optional = true,
		types = { "string" }
	},
	{ name = "itemIds", optional = false, types = { "string" } },
	{
		name = "itemPositions",
		optional = false,
		types = { "string" }
	},
	{
		name = "placeId_arr",
		optional = false,
		types = { "string" }
	},
	{
		name = "positionsInRow",
		optional = true,
		types = { "string" }
	},
	{
		name = "positionsInTopic",
		optional = true,
		types = { "string" }
	},
	{
		name = "rowNumbers",
		optional = true,
		types = { "string" }
	},
	{
		name = "totalNumberOfItems",
		optional = false,
		types = { "number" }
	},
	{
		name = "universeId_arr",
		optional = false,
		types = { "string" }
	}
}
table.freeze(Tbl5)

local function validateItemImpressionsGameFields(p10)
	-- upvalues: checkInterface (copy), Tbl5 (copy)
	return checkInterface(p10, Tbl5, false)
end

local function validateItemImpressionsGame(p10)
	-- upvalues: checkAll (copy), validateItemImpressionsCollectionId (copy), validateItemImpressionsGameFields (copy)
	return checkAll(p10, {
		validateItemImpressionsCollectionId,
		validateItemImpressionsGameFields
	})
end

local Tbl6 = {
	{
		name = "collectionPosition",
		optional = false,
		types = { "number" }
	},
	{
		name = "contentType",
		optional = false,
		types = { "string" }
	},
	{
		name = "feedRowNumbers",
		optional = true,
		types = { "string" }
	},
	{
		name = "friendStatuses",
		optional = false,
		types = { "string" }
	},
	{
		name = "interactionUuid",
		optional = true,
		types = { "string" }
	},
	{ name = "itemIds", optional = false, types = { "string" } },
	{
		name = "itemPositions",
		optional = false,
		types = { "string" }
	},
	{
		name = "positionsInRow",
		optional = true,
		types = { "string" }
	},
	{
		name = "positionsInTopic",
		optional = true,
		types = { "string" }
	},
	{
		name = "presenceUniverseIds",
		optional = false,
		types = { "string" }
	},
	{
		name = "presences",
		optional = false,
		types = { "string" }
	},
	{
		name = "rowNumbers",
		optional = true,
		types = { "string" }
	},
	{
		name = "sourceCarousel",
		optional = false,
		types = { "string" }
	},
	{
		name = "totalNumberOfItems",
		optional = false,
		types = { "number" }
	}
}
table.freeze(Tbl6)

local function validateItemImpressionsUserFields(p10)
	-- upvalues: checkInterface (copy), Tbl6 (copy)
	return checkInterface(p10, Tbl6, false)
end

local ItemImpressionsValidators = {
	Base = validateItemImpressionsBase,
	BaseFields = validateItemImpressionsBaseFields,
	CollectionId = validateItemImpressionsCollectionId,
	CollectionIdWithId = validateItemImpressionsCollectionIdWithId,
	CollectionIdWithStr = validateItemImpressionsCollectionIdWithStr,
	Game = validateItemImpressionsGame,
	GameFields = validateItemImpressionsGameFields,
	User = function(p10)
		-- upvalues: checkAll (copy), validateItemImpressionsCollectionId (copy), validateItemImpressionsUserFields (copy)
		return checkAll(p10, {
			validateItemImpressionsCollectionId,
			validateItemImpressionsUserFields
		})
	end,
	UserFields = validateItemImpressionsUserFields
}
table.freeze(ItemImpressionsValidators)

return table.freeze({
	itemImpressionsConfig = itemImpressionsConfig,
	sendItemImpressions = sendItemImpressions,
	itemImpressionsValidators = ItemImpressionsValidators,
	itemImpressionsShadowConfig = itemImpressionsShadowConfig,
	sendItemImpressionsShadow = sendItemImpressionsShadow,
	eventNames = Frozen
})