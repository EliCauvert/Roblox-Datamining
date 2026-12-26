-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local HttpClientModule = require(Parent.HttpClient)
local MonetizationOptionsModule = require(Parent.DataHydration.MonetizationOptions)
local CreateManageDevProductNetworkModule = require(script.Parent.createManageDevProductNetwork)

return function()
	-- upvalues: MonetizationOptionsModule (copy), CreateManageDevProductNetworkModule (copy), HttpClientModule (copy)
	return MonetizationOptionsModule.createMonetizationOptionsStore({
		network = CreateManageDevProductNetworkModule(HttpClientModule.createRequestInternalNetwork(), { label = "MonetizationOptions" })
	})
end