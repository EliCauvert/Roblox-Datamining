-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local UniverseActivationModule = require(script:FindFirstAncestor("BuildExperience").Parent.DataHydration.UniverseActivation)

local function getEligibility(p1)
	-- upvalues: UniverseActivationModule (copy)
	return UniverseActivationModule.getUniverseActivationStore().getAndFetchEligibility(p1).data()
end

return {
	isSealBroken = function(p1): boolean
		-- upvalues: UniverseActivationModule (copy)
		local DataResult = UniverseActivationModule.getUniverseActivationStore().getAndFetchEligibility(p1).data()
		
		return DataResult ~= nil and DataResult.provisionalRatingAllowed ~= true
	end,
	isContentUnrated = function(p1): boolean
		-- upvalues: UniverseActivationModule (copy)
		local DataResult = UniverseActivationModule.getUniverseActivationStore().getAndFetchEligibility(p1).data()
		
		return DataResult ~= nil and DataResult.maturityRated ~= true
	end
}