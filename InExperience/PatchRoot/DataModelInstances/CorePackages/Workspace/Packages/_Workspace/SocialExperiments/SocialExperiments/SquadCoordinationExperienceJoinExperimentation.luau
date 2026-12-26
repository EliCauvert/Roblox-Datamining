-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local ExperimentCacheManager = require(script:FindFirstAncestor("SocialExperiments").Parent.ExperimentCacheManager).ExperimentCacheManager
local SquadCoordinationExperienceJoinExperimentLayer = game:DefineFastString("SquadCoordinationExperienceJoinExperimentLayer", "Party.Coordination.ExperienceJoin")
local IsSquadCoordinationExperienceJoinExperimentExposureEnabled = game:DefineFastFlag("IsSquadCoordinationExperienceJoinExperimentExposureEnabled", false)
local IsSquadLobbySessionEnabled = game:DefineFastFlag("IsSquadLobbySessionEnabled", false)

local function getIsUserInTreatment(Str) --[[ Line: 12 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: ExperimentCacheManager (copy), SquadCoordinationExperienceJoinExperimentLayer (copy)
	local LayerVariables = ExperimentCacheManager.default:getLayerVariables(SquadCoordinationExperienceJoinExperimentLayer)
	
	return if LayerVariables and LayerVariables[Str] ~= nil then LayerVariables[Str] else false
end

return {
	getIsSquadLobbySessionEnabled = function()
		-- upvalues: IsSquadLobbySessionEnabled (copy)
		return IsSquadLobbySessionEnabled
	end,
	getShouldOpenSLPFromExpPickerEnabled = function()
		-- upvalues: ExperimentCacheManager (copy), SquadCoordinationExperienceJoinExperimentLayer (copy), getIsUserInTreatment (copy)
		return getIsUserInTreatment("ShouldOpenSLPFromExpPickerEnabled")
	end,
	getShouldShowFTUXOnExpPickerEnabled = function()
		-- upvalues: ExperimentCacheManager (copy), SquadCoordinationExperienceJoinExperimentLayer (copy), getIsUserInTreatment (copy)
		return getIsUserInTreatment("ShouldShowFTUXOnExpPickerEnabled")
	end,
	getIsSearchIconOnExpPickerEnabled = function()
		-- upvalues: ExperimentCacheManager (copy), SquadCoordinationExperienceJoinExperimentLayer (copy), getIsUserInTreatment (copy)
		return getIsUserInTreatment("IsSearchIconOnExpPickerEnabled")
	end,
	getIsNewTooltipCopyEnabled = function()
		-- upvalues: ExperimentCacheManager (copy), SquadCoordinationExperienceJoinExperimentLayer (copy), getIsUserInTreatment (copy)
		return getIsUserInTreatment("IsNewTooltipCopyEnabled")
	end,
	logExposure = function()
		-- upvalues: IsSquadCoordinationExperienceJoinExperimentExposureEnabled (copy), ExperimentCacheManager (copy), SquadCoordinationExperienceJoinExperimentLayer (copy)
		if IsSquadCoordinationExperienceJoinExperimentExposureEnabled and ExperimentCacheManager.default:getLayerVariables(SquadCoordinationExperienceJoinExperimentLayer) ~= nil then
			ExperimentCacheManager.default:logLayerExposure(SquadCoordinationExperienceJoinExperimentLayer)
		end
	end
}