-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local NetworkRequests = script.Parent.networkRequests
local CreateUpdateProfileCustomizationModule = require(NetworkRequests.createUpdateProfileCustomization)
local CreateGetProfileCustomizationModule = require(NetworkRequests.createGetProfileCustomization)

return function(p1)
	-- upvalues: CreateUpdateProfileCustomizationModule (copy), CreateGetProfileCustomizationModule (copy)
	return {
		UpdateProfileCustomization = CreateUpdateProfileCustomizationModule(p1),
		GetProfileCustomization = CreateGetProfileCustomizationModule(p1)
	}
end