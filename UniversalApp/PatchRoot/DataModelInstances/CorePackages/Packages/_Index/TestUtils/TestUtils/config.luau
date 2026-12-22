local Parent = script.Parent.Parent
local _ = require(Parent.JestTypes)
local Object = require(Parent.LuauPolyfill).Object
local config = {
	bail = 0,
	changedFilesWithAncestor = false,
	changedSince = "",
	ci = false,
	collectCoverage = false,
	collectCoverageFrom = {},
	collectCoverageOnlyFrom = Object.None,
	coverageDirectory = "coverage",
	coverageProvider = "babel",
	coverageReporters = {},
	coverageThreshold = { global = {} },
	detectLeaks = false,
	detectOpenHandles = false,
	errorOnDeprecated = false,
	expand = false,
	filter = Object.None,
	findRelatedTests = false,
	forceExit = false,
	globalSetup = Object.None,
	globalTeardown = Object.None,
	json = false,
	lastCommit = false,
	listTests = false,
	logHeapUsage = false,
	maxConcurrency = 5,
	maxWorkers = 2,
	noSCM = Object.None,
	noStackTrace = false,
	stackDepth = 0,
	nonFlagArgs = {},
	notify = false,
	notifyMode = "failure-change",
	onlyChanged = false,
	onlyFailures = false,
	outputFile = Object.None,
	passWithNoTests = false,
	projects = {},
	replname = Object.None,
	reporters = {},
	rootDir = "/test_root_dir/",
	runTestsByPath = false,
	silent = false,
	skipFilter = false,
	snapshotFormat = {},
	testFailureExitCode = 1,
	testNamePattern = "",
	testPathPattern = "",
	testResultsProcessor = Object.None,
	testSequencer = "@jest/test-sequencer",
	testTimeout = 5000,
	updateSnapshot = "none",
	useStderr = false,
	verbose = false,
	watch = false,
	watchAll = false,
	watchPlugins = {},
	watchman = false
}
local config1 = {
	automock = false,
	cache = false,
	clearMocks = false,
	coveragePathIgnorePatterns = {},
	cwd = "/test_root_dir/",
	detectLeaks = false,
	detectOpenHandles = false,
	displayName = Object.None,
	errorOnDeprecated = false,
	extensionsToTreatAsEsm = {},
	fakeTimers = { enableGlobally = false },
	filter = Object.None,
	forceCoverageMatch = {},
	globalSetup = Object.None,
	globalTeardown = Object.None,
	globals = {},
	haste = {},
	id = "test_name",
	injectGlobals = true,
	moduleDirectories = {},
	moduleFileExtensions = { "js" },
	moduleNameMapper = {},
	modulePathIgnorePatterns = {},
	modulePaths = {},
	mockDataModel = false,
	oldFunctionSpying = true,
	prettierPath = "prettier",
	resetMocks = false,
	resetModules = false,
	resolver = Object.None,
	restoreMocks = false,
	rootDir = "/test_root_dir/",
	roots = {},
	runner = "jest-runner",
	runtime = "/test_module_loader_path",
	sandboxInjectedGlobals = {},
	setupFiles = {},
	setupFilesAfterEnv = {},
	skipFilter = false,
	skipNodeResolution = false,
	slowTestThreshold = 5,
	snapshotFormat = {},
	snapshotResolver = Object.None,
	snapshotSerializers = {},
	testEnvironment = Parent.JestEnvironmentLuau,
	testEnvironmentOptions = {},
	testLocationInResults = false,
	testMatch = {},
	testPathIgnorePatterns = {},
	testRegex = { "\\.test\\.js$" },
	testRunner = "jest-circus/runner",
	testURL = "http =//localhost",
	timers = "real",
	transform = {},
	transformIgnorePatterns = {},
	unmockedModulePathPatterns = Object.None,
	watchPathIgnorePatterns = {}
}

local function merge(Tbl, List, p1)
	local List1 = {}
	
	for i in List do
		if Tbl[i] == nil then
			table.insert(List1, (tostring(i)))
		end
	end
	if #List1 > 0 then
		error(`Properties that are not part of {p1} type were passed: \{ "{table.concat(List1, "\", \"")}" }`)
	end
	local Copy = table.clone(Tbl)
	
	for i1, value in List do
		Copy[i1] = value
	end
	return Copy
end

return {
	makeGlobalConfig = function(p2)
		-- upvalues: merge (copy), config (copy)
		return (merge(config, p2 or {}, "GlobalConfig"))
	end,
	makeProjectConfig = function(p2)
		-- upvalues: merge (copy), config1 (copy)
		return (merge(config1, p2 or {}, "ProjectConfig"))
	end
}