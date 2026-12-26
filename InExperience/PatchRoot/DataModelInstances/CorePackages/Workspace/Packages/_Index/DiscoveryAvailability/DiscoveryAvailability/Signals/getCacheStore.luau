-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SignalsModule = require(script:FindFirstAncestor("DiscoveryAvailability").Parent.Signals)
local _ = require(script.Parent.CacheStoreTypes)

return SignalsModule.createComputed(function()
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	
	return {
		getHomePageDataSource = Signal,
		setHomePageDataSource = Signal2
	}
end)