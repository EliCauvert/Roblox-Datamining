return {
	displayName = "Devices",
	mockDataModel = true,
	testMatch = { "**/*.test" },
	testPathIgnorePatterns = { "/View/React/" },
	setupFiles = { script.Parent.jestSetup }
}