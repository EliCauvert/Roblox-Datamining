local SendRequestFunction = require(script:FindFirstAncestor("UserSettings").Parent.HttpClient.buildRequest).sendRequest
local config = {
	GetUserSettings = {
		analyticsKey = "user-settings.settings-and-options.get",
		base = "apis",
		from = "modules/app-common/data-hydration/src/UserSettings/userSettingsRequests.lua:42-54",
		method = "GET",
		name = "GetUserSettings",
		path = "/user-settings-api/v1/user-settings"
	},
	UpdateUserSettings = {
		analyticsKey = "user-settings.update.post",
		base = "apis",
		from = "modules/app-common/data-hydration/src/UserSettings/userSettingsRequests.lua:56-69",
		method = "POST",
		name = "UpdateUserSettings",
		path = "/user-settings-api/v1/user-settings",
		retry = false,
		body = {
			accountTheme = { field = "accountTheme", kind = "field" }
		}
	}
}

local function decodeGetUserSettings(p1)
	return p1
end

local function decodeUpdateUserSettings(p1)
	return p1
end

return {
	definitions = table.freeze(config),
	GetUserSettings = function(p1)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetUserSettings (copy)
		return SendRequestFunction(config.GetUserSettings, nil, { decode = p1 or decodeGetUserSettings })
	end,
	UpdateUserSettings = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeUpdateUserSettings (copy)
		return SendRequestFunction(config.UpdateUserSettings, p1, { decode = p2 or decodeUpdateUserSettings })
	end
}