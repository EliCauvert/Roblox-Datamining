-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local NetworkRequests = script.Parent.networkRequests
local CreateGetUserProfileSettingsModule = require(NetworkRequests.createGetUserProfileSettings)
local CreateSetUserProfileSettingsModule = require(NetworkRequests.createSetUserProfileSettings)

return function(p1)
	-- upvalues: CreateGetUserProfileSettingsModule (copy), CreateSetUserProfileSettingsModule (copy)
	return {
		GetUserProfileSettings = CreateGetUserProfileSettingsModule(p1),
		SetUserProfileSettings = CreateSetUserProfileSettingsModule(p1)
	}
end