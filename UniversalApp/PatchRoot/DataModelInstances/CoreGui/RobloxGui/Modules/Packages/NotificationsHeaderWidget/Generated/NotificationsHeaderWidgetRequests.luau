local SendRequestFunction = require(script:FindFirstAncestor("NotificationsHeaderWidget").Parent.HttpClient.buildRequest).sendRequest

local function _(ValueType)
	return function(p1)
		-- upvalues: ValueType (copy)
		return if type(p1) == ValueType then if p1 == p1 then nil else "unexpected NaN value" else `{ValueType} expected, got {typeof(p1)}`
	end
end

local v1 = "number"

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
		name = "unreadNotifications",
		check = function(p3)
			-- upvalues: v1 (copy)
			return if type(p3) == v1 then if p3 == p3 then nil else "unexpected NaN value" else `{v1} expected, got {typeof(p3)}`
		end
	}
}

local function v4(p3): string?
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
	GetUnreadNotificationCount = {
		base = "notifications",
		from = "src/internal/LuaApp/Modules/LuaApp/Http/Requests/GetUnreadNotificationCount.lua:14-19",
		method = "GET",
		name = "GetUnreadNotificationCount",
		path = "/v2/stream-notifications/unread-count",
		retry = false,
		shouldSendAnalytics = false
	}
}
local NotificationsHeaderWidgetRequestsModule = { definitions = table.freeze(config) }

local function decodeGetUnreadNotificationCount(p4)
	-- upvalues: NotificationsHeaderWidgetRequestsModule (copy)
	local CheckGetUnreadNotificationCountResult, CheckGetUnreadNotificationCountResult2 = NotificationsHeaderWidgetRequestsModule.checkGetUnreadNotificationCount(p4)
	
	if not CheckGetUnreadNotificationCountResult then
		error(`GetUnreadNotificationCount response: {CheckGetUnreadNotificationCountResult2}`)
	end
	return p4
end

function NotificationsHeaderWidgetRequestsModule.GetUnreadNotificationCount(p4)
	-- upvalues: SendRequestFunction (copy), config (copy), decodeGetUnreadNotificationCount (copy)
	return SendRequestFunction(config.GetUnreadNotificationCount, nil, { decode = p4 or decodeGetUnreadNotificationCount })
end

function NotificationsHeaderWidgetRequestsModule.checkGetUnreadNotificationCount(p4)
	-- upvalues: v4 (copy)
	local v2 = v4(p4)
	
	return v2 == nil, v2
end

return NotificationsHeaderWidgetRequestsModule