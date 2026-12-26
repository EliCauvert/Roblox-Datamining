-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local SignalsModule = require(Parent.Signals)
local CreateProfileCTAStoreModule = require(script.Parent.createProfileCTAStore)
local Computed = nil
Computed = if require(Parent.SharedFlags).FFlagJoinabilityCTARefactor then SignalsModule.createComputed(function()
	-- upvalues: CreateProfileCTAStoreModule (copy)
	return CreateProfileCTAStoreModule()
end) else SignalsModule.createComputed(CreateProfileCTAStoreModule)

return {
	get = function()
		-- upvalues: Computed (ref)
		return Computed(false)
	end
}