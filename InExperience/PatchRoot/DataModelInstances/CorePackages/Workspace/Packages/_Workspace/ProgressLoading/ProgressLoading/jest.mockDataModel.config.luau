local JestConfigsModule = require(script.Parent.Parent.Dev.JestConfigs)

return {
	displayName = "ProgressLoading-MockDataModel",
	mockDataModel = true,
	testMatch = {
		"**/LoadingScreenMilestones/**/*.test",
		"**/RatingDisplay/RejoinHistory.test",
		"**/createJoiningUniverseId.test"
	},
	setupFilesAfterEnv = {
		JestConfigsModule.setupFiles.LogHandler,
		JestConfigsModule.setupFiles.UIBloxInitializer,
		JestConfigsModule.setupFiles.createPromiseRejectionHandler(),
		JestConfigsModule.setupFiles.RetryTimes
	}
}