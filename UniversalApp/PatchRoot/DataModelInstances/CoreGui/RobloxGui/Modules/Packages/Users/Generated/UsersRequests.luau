local Parent = script:FindFirstAncestor("Users").Parent
local SendRequestFunction = require(Parent.HttpClient.buildRequest).sendRequest
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local config = {
	GetProfiles = {
		base = "apis",
		from = "modules/social/user-profiles/src/Stores/UserProfileStore.lua:158-180",
		method = "POST",
		name = "GetProfiles",
		path = "/user-profile-api/v1/user/profiles/get-profiles",
		priority = 0,
		retry = false,
		shouldSendAnalytics = false,
		body = {
			fields = { field = "fields", kind = "field" },
			userIds = { field = "userIds", kind = "field" }
		},
		transportTimeoutMs = function()
			-- upvalues: HostFlagsModule (copy)
			return HostFlagsModule().FIntUserProfileStoreHttpTimeout
		end
	}
}

local function decodeGetProfiles(p1)
	return p1
end

return {
	definitions = table.freeze(config),
	GetProfiles = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetProfiles (copy)
		return SendRequestFunction(config.GetProfiles, p1, { decode = p2 or decodeGetProfiles })
	end
}