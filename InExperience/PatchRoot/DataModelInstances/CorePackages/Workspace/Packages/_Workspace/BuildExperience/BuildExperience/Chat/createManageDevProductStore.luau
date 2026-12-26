-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local DeveloperProductModule = require(Parent.DataHydration.DeveloperProduct)
local HttpClientModule = require(Parent.HttpClient)
local CreateManageDevProductNetworkModule = require(script.Parent.createManageDevProductNetwork)

return function()
	-- upvalues: DeveloperProductModule (copy), CreateManageDevProductNetworkModule (copy), HttpClientModule (copy)
	return DeveloperProductModule.createDeveloperProductStore({
		network = CreateManageDevProductNetworkModule(HttpClientModule.createRequestInternalNetwork())
	})
end