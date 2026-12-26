-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local JestConfigsModule = require(script.Parent.Parent.Dev.JestConfigs)

return {
	displayName = "EditProfileBackground-MockDataModel",
	mockDataModel = true,
	testMatch = {
		"**/AvatarModelPrefetch.test",
		"**/DisplayBackground.test",
		"**/DisplayBackgroundSeamlessOnly.test",
		"**/EditProfileBackgroundPage.test",
		"**/StandInAvatar.test"
	},
	setupFilesAfterEnv = {
		JestConfigsModule.setupFiles.LogHandler,
		JestConfigsModule.setupFiles.UIBloxInitializer,
		JestConfigsModule.setupFiles.createPromiseRejectionHandler(),
		script.Parent.TestHelpers.collisionMatcherSetup,
		JestConfigsModule.setupFiles.RetryTimes
	}
}