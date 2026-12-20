local _ = require(script.Parent.types)
local Callback = nil

local function formatTestResult(p1, Callback1, p2)
	-- upvalues: Callback (ref)
	local AssertionResults = {}
	
	for _, testResult in p1.testResults do
		table.insert(AssertionResults, Callback(testResult))
	end
	if p1.testExecError == nil then
		local IsNumFailingTestsMatch = p1.numFailingTests == 0
		
		return {
			summary = "",
			assertionResults = AssertionResults,
			coverage = if Callback1 == nil then p1.coverage else Callback1(p1.coverage, p2),
			endTime = p1.perfStats["end"],
			message = if p1.failureMessage == nil then "" else p1.failureMessage,
			name = p1.testFilePath,
			startTime = p1.perfStats.start,
			status = if IsNumFailingTestsMatch then "passed" else "failed"
		}
	else
		local UnixTimestampMillis = DateTime.now().UnixTimestampMillis
		
		return {
			status = "failed",
			summary = "",
			assertionResults = AssertionResults,
			coverage = {},
			endTime = UnixTimestampMillis,
			message = if p1.failureMessage == nil then p1.testExecError.message else p1.failureMessage,
			name = p1.testFilePath,
			startTime = UnixTimestampMillis
		}
	end
end

Callback = function(p3)
	local config = {
		failureMessages = nil,
		ancestorTitles = p3.ancestorTitles,
		duration = p3.duration,
		fullName = p3.fullName,
		location = p3.location,
		status = p3.status,
		title = p3.title
	}
	
	if p3.failureMessages then
		config.failureMessages = p3.failureMessages
	end
	return config
end

return function(Tbl, p3, p4)
	-- upvalues: formatTestResult (copy)
	local TestResults = {}
	
	for _, testResult in Tbl.testResults do
		table.insert(TestResults, (formatTestResult(testResult, p3, p4)))
	end
	local Copy = table.clone(Tbl)
	Copy.testResults = TestResults
	
	return Copy
end