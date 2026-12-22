local SendRequestFunction = require(script:FindFirstAncestor("BuyRobuxHeaderWidget").Parent.HttpClient.buildRequest).sendRequest

local function _(ValueType)
	return function(p1)
		-- upvalues: ValueType (copy)
		return if type(p1) == ValueType then if p1 == p1 then nil else "unexpected NaN value" else `{ValueType} expected, got {typeof(p1)}`
	end
end

local v1 = "number"
local v2 = "boolean"

local _ = function(p1)
	return function(p2): string?
		-- upvalues: p1 (copy)
		if type(p2) ~= "table" then
			return `table expected, got {typeof(p2)}`
		end
		local CheckResult = nil
		for _, value in p1 do
			CheckResult = value.check(p2[value.name])
			
			if CheckResult ~= nil then
				return `[interface] bad value for {value.name}:\n\t{CheckResult}`
			end
		end
		return nil
	end
end

local list = {
	{
		name = "is_virtual_item_available",
		check = function(p3)
			-- upvalues: v2 (copy)
			return if type(p3) == v2 then if p3 == p3 then nil else "unexpected NaN value" else `{v2} expected, got {typeof(p3)}`
		end
	},
	{
		name = "active_virtual_item_start_time_seconds_utc",
		check = function(p3)
			-- upvalues: v1 (copy)
			return if type(p3) == v1 then if p3 == p3 then nil else "unexpected NaN value" else `{v1} expected, got {typeof(p3)}`
		end
	}
}

local function v5(p3): string?
	-- upvalues: list (copy)
	if type(p3) ~= "table" then
		return `table expected, got {typeof(p3)}`
	end
	local CheckResult = nil
	for _, value in list do
		CheckResult = value.check(p3[value.name])
		
		if CheckResult ~= nil then
			return `[interface] bad value for {value.name}:\n\t{CheckResult}`
		end
	end
	return nil
end

local config = {
	GetRobuxBadge = {
		base = "apis",
		from = "src/internal/LuaApp/Modules/LuaApp/Http/Requests/GetRobuxBadge.lua:17-20",
		method = "GET",
		name = "GetRobuxBadge",
		path = "/robuxbadge/v1/robuxbadge",
		retry = false,
		shouldSendAnalytics = false
	}
}
local BuyRobuxHeaderWidgetRequestsModule = { definitions = table.freeze(config) }

local function decodeGetRobuxBadge(p4)
	-- upvalues: BuyRobuxHeaderWidgetRequestsModule (copy)
	local CheckGetRobuxBadgeResult, CheckGetRobuxBadgeResult2 = BuyRobuxHeaderWidgetRequestsModule.checkGetRobuxBadge(p4)
	
	if not CheckGetRobuxBadgeResult then
		error(`GetRobuxBadge response: {CheckGetRobuxBadgeResult2}`)
	end
	return p4
end

function BuyRobuxHeaderWidgetRequestsModule.GetRobuxBadge(p4)
	-- upvalues: SendRequestFunction (copy), config (copy), decodeGetRobuxBadge (copy)
	return SendRequestFunction(config.GetRobuxBadge, nil, { decode = p4 or decodeGetRobuxBadge })
end

function BuyRobuxHeaderWidgetRequestsModule.checkGetRobuxBadge(p4)
	-- upvalues: v5 (copy)
	local v3 = v5(p4)
	
	return v3 == nil, v3
end

return BuyRobuxHeaderWidgetRequestsModule