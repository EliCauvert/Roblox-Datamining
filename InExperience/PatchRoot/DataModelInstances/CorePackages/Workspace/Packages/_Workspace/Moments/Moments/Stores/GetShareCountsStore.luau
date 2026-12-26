-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local SignalsModule = require(script:FindFirstAncestor("Moments").Parent.Signals)
local CreateShareCountsStoreModule = require(script.createShareCountsStore)

return SignalsModule.createComputed(function()
	-- upvalues: CreateShareCountsStoreModule (copy)
	return CreateShareCountsStoreModule()
end)