-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Home = script:FindFirstAncestor("Home")
local SignalsModule = require(Home.Parent.Signals)
local CreateHomePageAutoRefreshStoreModule = require(Home.createHomePageAutoRefreshStore)

return SignalsModule.createComputed(function()
	-- upvalues: CreateHomePageAutoRefreshStoreModule (copy)
	return CreateHomePageAutoRefreshStoreModule()
end)