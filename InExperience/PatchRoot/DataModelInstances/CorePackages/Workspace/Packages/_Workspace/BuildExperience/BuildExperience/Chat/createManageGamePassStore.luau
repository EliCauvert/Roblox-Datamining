-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local GamePassConfigModule = require(Parent.DataHydration.GamePassConfig)
local HttpClientModule = require(Parent.HttpClient)
local CreateManageDevProductNetworkModule = require(script.Parent.createManageDevProductNetwork)

return function()
	-- upvalues: GamePassConfigModule (copy), CreateManageDevProductNetworkModule (copy), HttpClientModule (copy)
	return GamePassConfigModule.createGamePassConfigStore({
		network = CreateManageDevProductNetworkModule(HttpClientModule.createRequestInternalNetwork(), { label = "GamePassConfig" })
	})
end