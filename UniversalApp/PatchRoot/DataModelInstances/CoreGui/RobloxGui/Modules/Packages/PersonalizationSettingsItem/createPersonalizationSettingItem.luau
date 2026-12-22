local Parent = script:FindFirstAncestor("PersonalizationSettingsItem").Parent
local SignalsModule = require(Parent.Signals)
local GetLocalizationStoreFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local OpenPersonalizationSettingsModule = require(script.Parent.openPersonalizationSettings)
local PersonalizationSurfaceKeysModule = require(script.Parent.personalizationSurfaceKeys)

return function(p1)
	-- upvalues: GetRuntimeHostFunction (copy), PersonalizationSurfaceKeysModule (copy), GetLocalizationStoreFunction (copy), SignalsModule (copy), OpenPersonalizationSettingsModule (copy)
	local RuntimeHost = GetRuntimeHostFunction()
	local SurfacePolicy = PersonalizationSurfaceKeysModule.surfacePolicies[p1]
	local FeatureAccountSettingsHeadingTabPersonalizedRecommendationsText = GetLocalizationStoreFunction().getText("Feature.AccountSettings.Heading.Tab.PersonalizedRecommendations")
	local Computed = SignalsModule.createComputed(function(p2): boolean
		-- upvalues: SurfacePolicy (copy), RuntimeHost (copy), PersonalizationSurfaceKeysModule (upval)
		return SurfacePolicy ~= nil and (RuntimeHost.experiments.policy(PersonalizationSurfaceKeysModule.settingsPolicy, p2) == true and RuntimeHost.experiments.policy(SurfacePolicy, p2) == true)
	end)
	
	return SignalsModule.createComputed(function(p2)
		-- upvalues: Computed (copy), FeatureAccountSettingsHeadingTabPersonalizedRecommendationsText (copy), OpenPersonalizationSettingsModule (upval), p1 (copy)
		return if Computed(p2) then {
			id = "personalizationSettings",
			text = FeatureAccountSettingsHeadingTabPersonalizedRecommendationsText(p2),
			onActivated = function()
				-- upvalues: OpenPersonalizationSettingsModule (upval), p1 (upval)
				OpenPersonalizationSettingsModule(p1)
			end
		} else nil
	end)
end