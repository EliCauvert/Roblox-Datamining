-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local JestConfigsModule = require(script.Parent.Parent.Dev.JestConfigs)

return {
	displayName = "ExpChat",
	mockDataModel = false,
	testMatch = { "**/*.test" },
	testPathIgnorePatterns = {
		"GetChatModerationStore",
		"GetUserChatSettingsStore",
		"useDictationAudioPipeline.test"
	},
	setupFilesAfterEnv = {
		JestConfigsModule.setupFiles.ErrorLogHandler,
		JestConfigsModule.setupFiles.UIBloxInitializer,
		JestConfigsModule.setupFiles.createPromiseRejectionHandler(),
		JestConfigsModule.setupFiles.RetryTimes,
		script.Parent.setupJest
	}
}