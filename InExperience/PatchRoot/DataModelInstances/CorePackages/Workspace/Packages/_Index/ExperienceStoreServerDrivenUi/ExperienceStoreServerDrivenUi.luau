-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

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
	registerExperienceStoreComponents = require(script.System.registerExperienceStoreComponents),
	["jest.config"] = script["jest.config"]
}