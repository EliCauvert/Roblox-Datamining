-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local JestConfigsModule = require(script:FindFirstAncestor("AppChat").Parent.Dev.JestConfigs)

return {
	displayName = "AppChat",
	testMatch = { "**/*.test" },
	setupFilesAfterEnv = {
		JestConfigsModule.setupFiles.UIBloxInitializer,
		JestConfigsModule.setupFiles.createPromiseRejectionHandler(),
		script.Parent.setupJest,
		script.Parent.setupLogger,
		JestConfigsModule.setupFiles.RetryTimes
	}
}