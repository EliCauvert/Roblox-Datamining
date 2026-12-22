local Parent = script:FindFirstAncestor("ServerConfiguredEvents").Parent
local Tbl = {
	eventName = "itemAction",
	description = "Fires for default user actions, primarily through SDUI",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 2, 4 })
}

local function itemActionConfig()
	-- upvalues: Parent (copy), Tbl (copy)
	local Copy = table.clone(Tbl)
	Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppItemActionEventThrottlingHundredthsPercent
	
	return Copy
end

local Tbl1 = {
	eventName = "itemActionShadow",
	description = "Shadow traffic for itemAction event recovery percentage",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 3, 4 })
}

local function itemActionShadowConfig()
	-- upvalues: Parent (copy), Tbl1 (copy)
	local Copy = table.clone(Tbl1)
	Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppItemActionShadowThrottlingHundredthsPercent
	
	return Copy
end

local Frozen = table.freeze({
	itemAction = "itemAction",
	itemActionShadow = "itemActionShadow"
})
local Frozen1 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

local function sendItemAction(EventContext, p1, p2)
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
	Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppItemActionEventThrottlingHundredthsPercent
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

local function sendItemActionShadow(EventContext, p3, p4)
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
	Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppItemActionShadowThrottlingHundredthsPercent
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
		v4, v50 = value(p8)
		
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

local function validateItemActionCollectionIdWithId(p10)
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

local function validateItemActionCollectionIdWithStr(p10)
	-- upvalues: checkInterface (copy), Tbl3 (copy)
	return checkInterface(p10, Tbl3, false)
end

local function validateItemActionCollectionId(p10)
	-- upvalues: checkAny (copy), validateItemActionCollectionIdWithId (copy), validateItemActionCollectionIdWithStr (copy)
	return checkAny(p10, {
		validateItemActionCollectionIdWithId,
		validateItemActionCollectionIdWithStr
	})
end

local Tbl4 = {
	{
		name = "actionType",
		optional = false,
		types = { "string" }
	},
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
		name = "feedRowNumber",
		optional = true,
		types = { "number" }
	},
	{
		name = "interactionUuid",
		optional = true,
		types = { "string" }
	},
	{ name = "itemId", optional = true, types = { "string" } },
	{
		name = "itemPosition",
		optional = true,
		types = { "number" }
	},
	{
		name = "positionInRow",
		optional = true,
		types = { "number" }
	},
	{
		name = "positionInTopic",
		optional = true,
		types = { "number" }
	},
	{
		name = "rowNumber",
		optional = true,
		types = { "number" }
	},
	{
		name = "totalNumberOfItems",
		optional = false,
		types = { "number" }
	}
}
table.freeze(Tbl4)

local function validateItemActionBaseFields(p10)
	-- upvalues: checkInterface (copy), Tbl4 (copy)
	return checkInterface(p10, Tbl4, false)
end

local function validateItemActionBase(p10)
	-- upvalues: checkAll (copy), validateItemActionCollectionId (copy), validateItemActionBaseFields (copy)
	return checkAll(p10, {
		validateItemActionCollectionId,
		validateItemActionBaseFields
	})
end

local Tbl5 = {
	{
		name = "actionType",
		optional = false,
		types = { "string" }
	},
	{
		name = "contentType",
		optional = false,
		types = { "string" }
	},
	{
		name = "interactionUuid",
		optional = true,
		types = { "string" }
	}
}
table.freeze(Tbl5)

local function validateItemActionDialog(p10)
	-- upvalues: checkInterface (copy), Tbl5 (copy)
	return checkInterface(p10, Tbl5, false)
end

local Tbl6 = {
	{
		name = "actionType",
		optional = false,
		types = { "string" }
	},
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
		name = "feedRowNumber",
		optional = true,
		types = { "number" }
	},
	{
		name = "friendStatus",
		optional = false,
		types = { "string" }
	},
	{
		name = "interactionUuid",
		optional = true,
		types = { "string" }
	},
	{ name = "itemId", optional = false, types = { "string" } },
	{
		name = "itemPosition",
		optional = false,
		types = { "number" }
	},
	{
		name = "positionInRow",
		optional = true,
		types = { "number" }
	},
	{
		name = "positionInTopic",
		optional = true,
		types = { "number" }
	},
	{
		name = "presence",
		optional = false,
		types = { "string" }
	},
	{
		name = "presenceUniverseId",
		optional = false,
		types = { "string" }
	},
	{
		name = "rowNumber",
		optional = true,
		types = { "number" }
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

local function validateItemActionUserFields(p10)
	-- upvalues: checkInterface (copy), Tbl6 (copy)
	return checkInterface(p10, Tbl6, false)
end

local ItemActionValidators = {
	Base = validateItemActionBase,
	BaseFields = validateItemActionBaseFields,
	CollectionId = validateItemActionCollectionId,
	CollectionIdWithId = validateItemActionCollectionIdWithId,
	CollectionIdWithStr = validateItemActionCollectionIdWithStr,
	Dialog = validateItemActionDialog,
	User = function(p10)
		-- upvalues: checkAll (copy), validateItemActionCollectionId (copy), validateItemActionUserFields (copy)
		return checkAll(p10, {
			validateItemActionCollectionId,
			validateItemActionUserFields
		})
	end,
	UserFields = validateItemActionUserFields
}
table.freeze(ItemActionValidators)

return table.freeze({
	itemActionConfig = itemActionConfig,
	sendItemAction = sendItemAction,
	itemActionValidators = ItemActionValidators,
	itemActionShadowConfig = itemActionShadowConfig,
	sendItemActionShadow = sendItemActionShadow,
	eventNames = Frozen
})