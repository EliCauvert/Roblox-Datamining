return {
	displayName = "DiscoveryAnalytics",
	mockDataModel = true,
	testMatch = { "**/*.test" },
	testPathIgnorePatterns = { "/View/React/" },
	setupFiles = { script.Parent.jestSetup }
}