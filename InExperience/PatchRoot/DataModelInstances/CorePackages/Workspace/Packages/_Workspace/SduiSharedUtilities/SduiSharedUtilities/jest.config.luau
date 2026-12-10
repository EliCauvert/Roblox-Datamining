local JestConfigsModule = require(script.Parent.Parent.Dev.JestConfigs)

return {
	displayName = "SduiSharedUtilities",
	testMatch = { "**/*.test" },
	testPathIgnorePatterns = {
		"SduiImagePreload.test",
		"SduiPageAnalytics.test",
		"createSduiApiStore.test",
		"captureScreenshotToShareableFileAsync.test"
	},
	setupFilesAfterEnv = {
		JestConfigsModule.setupFiles.LogHandler,
		JestConfigsModule.setupFiles.UIBloxInitializer,
		JestConfigsModule.setupFiles.createPromiseRejectionHandler(),
		JestConfigsModule.setupFiles.RetryTimes
	}
}