-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return {
	OpenGameDetails = require(script.OpenGameDetails),
	PeekView = require(script.PeekView),
	ExperienceDetailsPeekView = require(script.ExperienceDetailsPage.ExperienceDetailsPeekView),
	ExperienceDetailsBottomSheet = require(script.ExperienceDetailsPage.ExperienceDetailsBottomSheet),
	ExperienceDetailsFullPage = require(script.ExperienceDetailsPage.ExperienceDetailsFullPage),
	ExperienceDetailsPageUtils = require(script.ExperienceDetailsPage.ExperienceDetailsPageUtils),
	createExperienceDetailsPageTimer = require(script.ExperienceDetailsPage.createExperienceDetailsPageTimer),
	fetchExperienceDetailsPage = require(script.ExperienceDetailsPage.fetchExperienceDetailsPage),
	prefetchExperienceDetailsPage = require(script.ExperienceDetailsPage.ExperienceDetailsPrefetch).prefetchExperienceDetailsPage,
	getExperienceDetailsPageKey = require(script.ExperienceDetailsPage.getExperienceDetailsPageKey),
	useExperienceBannerImage = require(script.ExperienceDetailsPage.useExperienceBannerImage),
	AgeCheckUpsellDismissedData = require(script.Signals.AgeCheckUpsellDismissedData),
	AgeCheckUpsellRenderedData = require(script.Signals.AgeCheckUpsellRenderedData),
	["jest.config"] = script["jest.config"]
}