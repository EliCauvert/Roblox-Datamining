-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local JestConfigsModule = require(script.Parent.Parent.Dev.JestConfigs)

return {
	displayName = "InExperienceShop-MockDataModel",
	mockDataModel = true,
	testMatch = {
		"**/Mocks/**/*.test", "**/Mocks/*.test", "**/Api/**/*.test", "**/Api/*.test",
		"**/Stores/**/*.test", "**/Stores/*.test", "**/Internal/whenJoinSettles.test",
		"**/Hooks/useCloseOnCoreMenu.test", "**/initShopGlobalIcon.test",
		"**/submitFreeTrialMenuBadge.test", "**/submitFreeTrialTooltips.test",
		"**/submitFreeTrialTopBarChip.test"
	},
	setupFilesAfterEnv = {
		JestConfigsModule.setupFiles.UIBloxInitializer,
		JestConfigsModule.setupFiles.createPromiseRejectionHandler(),
		JestConfigsModule.setupFiles.RetryTimes
	}
}