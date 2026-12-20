return {
	displayName = "AppSdui",
	mockDataModel = true,
	testMatch = { "**/*.test" },
	testPathIgnorePatterns = { "/View/React/" },
	setupFiles = { script.Parent.jestSetup }
}