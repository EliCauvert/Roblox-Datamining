-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local ExperienceGuidelinesModule = require(Parent.DataHydration.ExperienceGuidelines)
local ExperienceQuestionnaireModule = require(Parent.DataHydration.ExperienceQuestionnaire)
local UniverseActivationModule = require(Parent.DataHydration.UniverseActivation)

return function(p1)
	-- upvalues: ExperienceGuidelinesModule (copy), UniverseActivationModule (copy), ExperienceQuestionnaireModule (copy)
	local ExperienceGuidelinesStore = ExperienceGuidelinesModule.getExperienceGuidelinesStore()
	local UniverseActivationStore = UniverseActivationModule.getUniverseActivationStore()
	ExperienceGuidelinesStore.refreshDetailedGuidelines(p1):catch(function() end)
	UniverseActivationStore.refreshEligibility(p1):catch(function() end)
	ExperienceQuestionnaireModule.getExperienceQuestionnaireStore().fetchEligibility(p1)
end