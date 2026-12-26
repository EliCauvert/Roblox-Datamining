-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local JestConfigsModule = require(script.Parent.Parent.Dev.JestConfigs)

return {
	displayName = "IAPExperience",
	testMatch = {
		"**/*.test", "!**/EconomicRestriction/**", "!**/Generic/DiscountRow.test",
		"!**/Generic/DiscountSummary.test", "!**/Generic/PriceLineItem.test",
		"!**/Generic/PriceSummary.test", "!**/Generic/PriceSummaryV2.test",
		"!**/Generic/UnifiedProductDetails.test"
	},
	setupFilesAfterEnv = {
		JestConfigsModule.setupFiles.UIBloxInitializer,
		JestConfigsModule.setupFiles.createPromiseRejectionHandler(),
		JestConfigsModule.setupFiles.RetryTimes
	}
}