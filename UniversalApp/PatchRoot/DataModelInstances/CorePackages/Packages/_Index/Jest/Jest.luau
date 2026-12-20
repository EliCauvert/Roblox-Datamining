local JestCoreModule = require(script.Parent.JestCore)

return {
	SearchSource = JestCoreModule.SearchSource,
	TestWatcher = JestCoreModule.TestWatcher,
	createTestScheduler = JestCoreModule.createTestScheduler,
	runCLI = JestCoreModule.runCLI,
	args = require(script["args.roblox"])
}