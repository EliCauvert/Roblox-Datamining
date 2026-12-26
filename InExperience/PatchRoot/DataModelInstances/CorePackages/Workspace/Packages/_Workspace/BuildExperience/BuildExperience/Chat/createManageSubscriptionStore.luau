-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local DeveloperSubscriptionModule = require(Parent.DataHydration.DeveloperSubscription)
local HttpClientModule = require(Parent.HttpClient)
local CreateManageDevProductNetworkModule = require(script.Parent.createManageDevProductNetwork)

return function()
	-- upvalues: DeveloperSubscriptionModule (copy), CreateManageDevProductNetworkModule (copy), HttpClientModule (copy)
	return DeveloperSubscriptionModule.createDeveloperSubscriptionStore({
		network = CreateManageDevProductNetworkModule(HttpClientModule.createRequestInternalNetwork(), { label = "DeveloperSubscription" })
	})
end