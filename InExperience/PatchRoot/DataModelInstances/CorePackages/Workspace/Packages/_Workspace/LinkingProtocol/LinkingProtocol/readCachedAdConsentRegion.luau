-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local MockableProxyServicesModule = require(script.Parent.Parent.MockableProxyServices)

return function()
	-- upvalues: MockableProxyServicesModule (copy)
	return MockableProxyServicesModule.AppStorageService:GetItem("CountryCode")
end