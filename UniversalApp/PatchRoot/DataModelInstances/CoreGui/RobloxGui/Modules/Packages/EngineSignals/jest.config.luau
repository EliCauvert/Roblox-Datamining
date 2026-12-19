return {
	displayName = "EngineSignals",
	mockDataModel = true,
	testMatch = { "**/*.test" },
	testPathIgnorePatterns = { "/View/React/" },
	setupFiles = { script.Parent.jestSetup }
}