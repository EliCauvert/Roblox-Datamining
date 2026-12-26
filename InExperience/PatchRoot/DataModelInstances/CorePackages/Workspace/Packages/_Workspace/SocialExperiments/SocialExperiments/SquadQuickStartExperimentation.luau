-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local ExperimentCacheManager = require(script:FindFirstAncestor("SocialExperiments").Parent.ExperimentCacheManager).ExperimentCacheManager
local SquadQuickStartExperimentLayer = game:DefineFastString("SquadQuickStartExperimentLayer", "Party.Formation.Create.User")
local SquadEnablePartyQuickStartVariant = game:DefineFastString("SquadEnablePartyQuickStartVariant", "enablePartyQuickStartChanges")
local EnablePartyQuickStartChanges2 = game:DefineFastFlag("EnablePartyQuickStartChanges2", false)

local function getIsUserInTreatment(p1)
	-- upvalues: ExperimentCacheManager (copy), SquadQuickStartExperimentLayer (copy)
	local LayerVariables = ExperimentCacheManager.default:getLayerVariables(SquadQuickStartExperimentLayer)
	
	return if LayerVariables and LayerVariables[p1] ~= nil then LayerVariables[p1] else false
end

return {
	getPartyQuickStartChangesEnabled = function()
		-- upvalues: EnablePartyQuickStartChanges2 (copy), SquadEnablePartyQuickStartVariant (copy), ExperimentCacheManager (copy), SquadQuickStartExperimentLayer (copy)
		local EnablePartyQuickStartChanges: boolean = EnablePartyQuickStartChanges2
		
		if not EnablePartyQuickStartChanges then
			local LayerVariables = ExperimentCacheManager.default:getLayerVariables(SquadQuickStartExperimentLayer)
			
			if LayerVariables and LayerVariables[SquadEnablePartyQuickStartVariant] ~= nil then
				return LayerVariables[SquadEnablePartyQuickStartVariant]
			end
			EnablePartyQuickStartChanges = false
		end
		return EnablePartyQuickStartChanges
	end,
	logExposure = function()
		-- upvalues: ExperimentCacheManager (copy), SquadQuickStartExperimentLayer (copy)
		if ExperimentCacheManager.default:getLayerVariables(SquadQuickStartExperimentLayer) ~= nil then
			ExperimentCacheManager.default:logLayerExposure(SquadQuickStartExperimentLayer)
		end
	end
}