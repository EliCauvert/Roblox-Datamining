-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local BuildContentRatingModule = require(Parent.DataHydration.BuildContentRating)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)

return function(UniverseId, Callback)
	-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), BuildContentRatingModule (copy), SignalsReactModule (copy), ReactModule (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		error = LocalizationStringsModule.PUBLISH_SUGGESTED_RATING_ERROR,
		forbidden = LocalizationStringsModule.PUBLISH_SUGGESTED_RATING_FORBIDDEN,
		stale = LocalizationStringsModule.PUBLISH_SUGGESTED_RATING_STALE
	})
	local BuildContentRatingStore = BuildContentRatingModule.getBuildContentRatingStore(false)
	local UseSignalStateResult = SignalsReactModule.useSignalState(BuildContentRatingStore.getAcceptFailure)
	local UseLocalizationResultEntry = if UseSignalStateResult == nil or UseSignalStateResult.universeId ~= UniverseId then nil else UseLocalizationResult[UseSignalStateResult.outcome]
	ReactModule.useEffect(function()
		-- upvalues: UseLocalizationResultEntry (copy), Callback (copy), BuildContentRatingStore (copy)
		if UseLocalizationResultEntry ~= nil then
			Callback(UseLocalizationResultEntry)
			BuildContentRatingStore.clearAcceptFailure()
		end
	end, {
		UseLocalizationResultEntry,
		Callback,
		BuildContentRatingStore
	})
end