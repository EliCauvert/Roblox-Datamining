-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local SignalsModule = require(script:FindFirstAncestor("DataHydration").Parent.Signals)
local CreateProfileInsightsStoreModule = require(script.Parent.createProfileInsightsStore)
local Computed = SignalsModule.createComputed(function()
	-- upvalues: CreateProfileInsightsStoreModule (copy)
	return CreateProfileInsightsStoreModule()
end)

return {
	get = function()
		-- upvalues: Computed (copy)
		return Computed(false)
	end
}