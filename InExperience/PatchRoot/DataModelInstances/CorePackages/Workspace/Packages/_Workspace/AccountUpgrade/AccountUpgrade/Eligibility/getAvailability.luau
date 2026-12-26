-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AccountUpgradeFlowModule = require(script:FindFirstAncestor("AccountUpgrade").AccountUpgradeFlow)
local GetPioneerAccountUpgradeAvailabilityModule = require(script.Parent.getPioneerAccountUpgradeAvailability)
local Map = {
	[AccountUpgradeFlowModule.Pioneer] = GetPioneerAccountUpgradeAvailabilityModule,
	[AccountUpgradeFlowModule.PioneerU13] = GetPioneerAccountUpgradeAvailabilityModule
}

return function(p1)
	-- upvalues: Map (copy)
	local Entry = Map[p1]
	assert(Entry ~= nil, `Unsupported account upgrade flow: {p1}`)
	
	return Entry()
end