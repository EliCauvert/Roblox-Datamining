return {
	DevStoreSeeAllPage = function()
		return require(script.Components.DevStoreSeeAllPage)
	end,
	GameItemDetailsPage = function()
		return require(script.Components.GameItemDetailsPage)
	end,
	SduiVirtualGameItemText = require(script.Components.SduiVirtualGameItemText),
	navigateToDevStoreSeeAll = function(...)
		return require(script.Navigation.navigateToDevStoreSeeAll)(...)
	end,
	registerExperienceStoreActions = require(script.Actions.registerExperienceStoreActions),
	registerExperienceStoreImpressions = require(script.Impressions.registerExperienceStoreImpressions),
	registerExperienceStoreComponents = require(script.System.registerExperienceStoreComponents),
	["jest.config"] = script["jest.config"]
}