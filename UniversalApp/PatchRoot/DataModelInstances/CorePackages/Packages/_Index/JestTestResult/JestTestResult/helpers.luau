local Parent = script.Parent
local _ = require(Parent.Parent.JestTypes)
local _ = require(Parent.types)

return {
	makeEmptyAggregatedTestResult = function()
		return {
			numFailedTestSuites = 0,
			numFailedTests = 0,
			numPassedTestSuites = 0,
			numPassedTests = 0,
			numPendingTestSuites = 0,
			numPendingTests = 0,
			numRuntimeErrorTestSuites = 0,
			numTodoTests = 0,
			numTotalTestSuites = 0,
			numTotalTests = 0,
			startTime = 0,
			success = true,
			wasInterrupted = false,
			openHandles = {},
			snapshot = {
				added = 0,
				didUpdate = false,
				failure = false,
				filesAdded = 0,
				filesRemoved = 0,
				filesUnmatched = 0,
				filesUpdated = 0,
				matched = 0,
				total = 0,
				unchecked = 0,
				unmatched = 0,
				updated = 0,
				filesRemovedList = {},
				uncheckedKeysByFile = {}
			},
			testResults = {}
		}
	end,
	buildFailureTestResult = function(TestFilePath, TestExecError)
		return {
			console = nil,
			displayName = nil,
			failureMessage = nil,
			leaks = false,
			numFailingTests = 0,
			numPassingTests = 0,
			numPendingTests = 0,
			numTodoTests = 0,
			skipped = false,
			openHandles = {},
			perfStats = { ["end"] = 0, runtime = 0, slow = false, start = 0 },
			snapshot = {
				added = 0,
				fileDeleted = false,
				matched = 0,
				unchecked = 0,
				unmatched = 0,
				updated = 0,
				uncheckedKeys = {}
			},
			testExecError = TestExecError,
			testFilePath = TestFilePath,
			testResults = {}
		}
	end,
	addResult = function(p1, p2)
		if not p2.numTodoTests then
			p2.numTodoTests = 0
		end
		table.insert(p1.testResults, p2)
		p1.numTotalTests += p2.numPassingTests + p2.numFailingTests + p2.numPendingTests + p2.numTodoTests
		p1.numFailedTests += p2.numFailingTests
		p1.numPassedTests += p2.numPassingTests
		p1.numPendingTests += p2.numPendingTests
		p1.numTodoTests += p2.numTodoTests
		
		if p2.testExecError then
			p1.numRuntimeErrorTestSuites += 1
		end
		if p2.skipped then
			p1.numPendingTestSuites += 1
		elseif p2.numFailingTests > 0 or p2.testExecError then
			p1.numFailedTestSuites += 1
		else
			p1.numPassedTestSuites += 1
		end
		if p2.snapshot.added > 0 then
			local Snapshot = p1.snapshot
			Snapshot.filesAdded += 1
		end
		if p2.snapshot.fileDeleted then
			local Snapshot = p1.snapshot
			Snapshot.filesRemoved += 1
		end
		if p2.snapshot.unmatched > 0 then
			local Snapshot = p1.snapshot
			Snapshot.filesUnmatched += 1
		end
		if p2.snapshot.updated > 0 then
			local Snapshot = p1.snapshot
			Snapshot.filesUpdated += 1
		end
		local Snapshot = p1.snapshot
		Snapshot.added += p2.snapshot.added
		local Snapshot1 = p1.snapshot
		Snapshot1.matched += p2.snapshot.matched
		local Snapshot2 = p1.snapshot
		Snapshot2.unchecked += p2.snapshot.unchecked
		
		if p2.snapshot.uncheckedKeys and #p2.snapshot.uncheckedKeys > 0 then
			table.insert(p1.snapshot.uncheckedKeysByFile, {
				filePath = p2.testFilePath,
				keys = p2.snapshot.uncheckedKeys
			})
		end
		local Snapshot3 = p1.snapshot
		Snapshot3.unmatched += p2.snapshot.unmatched
		local Snapshot4 = p1.snapshot
		Snapshot4.updated += p2.snapshot.updated
		local Snapshot5 = p1.snapshot
		Snapshot5.total += p2.snapshot.added + p2.snapshot.matched + p2.snapshot.unmatched + p2.snapshot.updated
	end,
	createEmptyTestResult = function()
		return {
			leaks = false,
			numFailingTests = 0,
			numPassingTests = 0,
			numPendingTests = 0,
			numTodoTests = 0,
			skipped = false,
			testFilePath = "",
			openHandles = {},
			perfStats = { ["end"] = 0, runtime = 0, slow = false, start = 0 },
			snapshot = {
				added = 0,
				fileDeleted = false,
				matched = 0,
				unchecked = 0,
				unmatched = 0,
				updated = 0,
				uncheckedKeys = {}
			},
			testResults = {}
		}
	end
}