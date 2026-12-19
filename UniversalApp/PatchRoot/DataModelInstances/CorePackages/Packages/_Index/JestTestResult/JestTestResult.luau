local HelpersModule = require(script.helpers)
local JestTestResultModule = {
	formatTestResults = require(script.formatTestResults),
	addResult = HelpersModule.addResult,
	buildFailureTestResult = HelpersModule.buildFailureTestResult,
	createEmptyTestResult = HelpersModule.createEmptyTestResult,
	makeEmptyAggregatedTestResult = HelpersModule.makeEmptyAggregatedTestResult
}
local _ = require(script.types)

return JestTestResultModule