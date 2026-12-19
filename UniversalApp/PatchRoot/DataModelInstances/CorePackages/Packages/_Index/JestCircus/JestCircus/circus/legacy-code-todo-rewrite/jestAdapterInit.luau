local Parent = script.Parent.Parent.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Object = LuauPolyfillModule.Object
local PromiseModule = require(Parent.Promise)
local ThroatModule = require(Parent.Throat)
local _ = require(Parent.JestEnvironment)
local CreateEmptyTestResultFunction = require(Parent.JestTestResult).createEmptyTestResult
local _ = require(Parent.JestTypes)
local ExpectModule = require(Parent.Expect)
local ExtractExpectedAssertionsErrorsFunction = ExpectModule.extractExpectedAssertionsErrors
local GetStateFunction1 = ExpectModule.getState
local SetStateFunction = ExpectModule.setState
local BindFunction = require(Parent.JestEach).bind
local JestMessageUtilModule = require(Parent.JestMessageUtil)
local FormatExecErrorFunction = JestMessageUtilModule.formatExecError
local FormatResultsErrorsFunction = JestMessageUtilModule.formatResultsErrors
local JestSnapshotModule = require(Parent.JestSnapshot)
local SnapshotState = JestSnapshotModule.SnapshotState
local AddSerializerFunction = JestSnapshotModule.addSerializer
local BuildSnapshotResolverFunction = JestSnapshotModule.buildSnapshotResolver
local Default = require(script.Parent.Parent).default
local DefaultFunction1 = require(script.Parent.Parent.run).default
local StateModule = require(script.Parent.Parent.state)
local ROOTDESCRIBEBLOCKNAME = StateModule.ROOT_DESCRIBE_BLOCK_NAME
local AddEventHandlerFunction = StateModule.addEventHandler
local DispatchFunction = StateModule.dispatch
local GetStateFunction = StateModule.getState
local GetTestIDFunction = require(script.Parent.Parent.utils).getTestID
local DefaultFunction = require(script.Parent.jestExpect).default
local Callback = nil
local EventHandler = nil
local Callback2 = nil
local Callback1 = nil
local JestAdapterInitModule = {
	initialize = function(p1)
		-- upvalues: PromiseModule (copy), GetStateFunction (copy), ThroatModule (copy), Object (copy), Default (copy), BindFunction (copy), AddEventHandlerFunction (copy), EventHandler (ref), DefaultFunction (copy), DispatchFunction (copy), Array (copy), AddSerializerFunction (copy), BuildSnapshotResolverFunction (copy), SnapshotState (copy), SetStateFunction (copy), Callback (ref)
		local Config = p1.config
		local Environment = p1.environment
		local GlobalConfig = p1.globalConfig
		local LocalRequireFunction = p1.localRequire
		local SetGlobalsForRuntimeFunction = p1.setGlobalsForRuntime
		local TestPath = p1.testPath
		
		return PromiseModule.resolve():andThen(function()
			-- upvalues: GlobalConfig (copy), GetStateFunction (upval), ThroatModule (upval), Object (upval), Default (upval), BindFunction (upval), AddEventHandlerFunction (upval), EventHandler (upval), Environment (copy), DefaultFunction (upval), SetGlobalsForRuntimeFunction (copy), Config (copy), DispatchFunction (upval), Array (upval), AddSerializerFunction (upval), LocalRequireFunction (copy), BuildSnapshotResolverFunction (upval), TestPath (copy), SnapshotState (upval), SetStateFunction (upval), Callback (upval)
			if GlobalConfig.testTimeout ~= nil and GlobalConfig.testTimeout > 0 then
				GetStateFunction().testTimeout = GlobalConfig.testTimeout
			end
			local ThroatModuleResult = ThroatModule(GlobalConfig.maxConcurrency)
			local AssignResult = Object.assign({}, Default, {
				fdescribe = Default.describe.only,
				fit = Default.it.only,
				xdescribe = Default.describe.skip,
				xit = Default.it.skip,
				xtest = Default.it.skip
			})
			local Test = AssignResult.test
			local Test1 = AssignResult.test
			
			local function concurrent_(p2, Callback, p3)
				-- upvalues: ThroatModuleResult (copy), AssignResult (copy)
				local Promise = ThroatModuleResult(function()
					-- upvalues: Callback (copy)
					return Callback()
				end)
				Promise:catch(function() end)
				AssignResult.test(p2, function()
					-- upvalues: Promise (copy)
					return Promise
				end, p3)
			end
			
			local self = setmetatable({}, {
				__call = function(_, p2, p3, p4)
					-- upvalues: concurrent_ (copy)
					concurrent_(p2, p3, p4)
				end
			})
			
			local function only_(p2, Callback, p3)
				-- upvalues: ThroatModuleResult (copy), Test1 (copy)
				local v1 = ThroatModuleResult(function()
					-- upvalues: Callback (copy)
					return Callback()
				end)
				Test1.only(p2, function()
					-- upvalues: v1 (copy)
					return v1
				end, p3)
			end
			
			local self1 = setmetatable({}, {
				__call = function(_, p2, p3, p4)
					-- upvalues: only_ (copy)
					return only_(p2, p3, p4)
				end
			})
			self.only = self1
			self.skip = Test1.skip
			self.each = BindFunction(Test1, false)
			self.skip.each = BindFunction(Test1.skip, false)
			self1.each = BindFunction(Test1.only, false)
			Test.concurrent = self
			AddEventHandlerFunction(EventHandler)
			
			if Environment.handleTestEvent ~= nil then
				local HandleTestEventFunction = Environment.handleTestEvent
				AddEventHandlerFunction(function(...)
					-- upvalues: HandleTestEventFunction (copy), Environment (upval)
					return HandleTestEventFunction(Environment, ...)
				end)
			end
			local AssignResult1 = Object.assign({}, AssignResult, { expect = DefaultFunction(GlobalConfig) })
			AssignResult1.expectExtended = AssignResult1.expect
			SetGlobalsForRuntimeFunction(AssignResult1)
			
			if Config.injectGlobals then
				Object.assign(Environment.global, AssignResult1)
			end
			DispatchFunction({
				name = "setup",
				runtimeGlobals = AssignResult1,
				testNamePattern = GlobalConfig.testNamePattern
			}):expect()
			
			if Config.testLocationInResults then
				DispatchFunction({ name = "include_test_location_in_result" }):expect()
			end
			Array.forEach(Array.reverse(Array.concat(Config.snapshotSerializers)), function(p2)
				-- upvalues: AddSerializerFunction (upval), LocalRequireFunction (upval)
				return AddSerializerFunction(LocalRequireFunction(p2))
			end)
			local NewSnapshotState = SnapshotState.new(BuildSnapshotResolverFunction(Config, LocalRequireFunction):expect():resolveSnapshotPath(TestPath), {
				expand = GlobalConfig.expand,
				snapshotFormat = Config.snapshotFormat,
				updateSnapshot = GlobalConfig.updateSnapshot
			})
			SetStateFunction({ snapshotState = NewSnapshotState, testPath = TestPath })
			AddEventHandlerFunction(Callback(NewSnapshotState))
			
			return { globals = AssignResult, snapshotState = NewSnapshotState }
		end)
	end,
	runAndTransformResultsToJestFormat = function(p1)
		-- upvalues: PromiseModule (copy), DefaultFunction1 (copy), Array (copy), ROOTDESCRIBEBLOCKNAME (copy), Boolean (copy), FormatResultsErrorsFunction (copy), FormatExecErrorFunction (copy), DispatchFunction (copy), Object (copy), CreateEmptyTestResultFunction (copy)
		local Config = p1.config
		local GlobalConfig = p1.globalConfig
		local TestPath = p1.testPath
		
		return PromiseModule.resolve():andThen(function()
			-- upvalues: PromiseModule (upval), DefaultFunction1 (upval), Array (upval), ROOTDESCRIBEBLOCKNAME (upval), Boolean (upval), FormatResultsErrorsFunction (upval), Config (copy), GlobalConfig (copy), TestPath (copy), FormatExecErrorFunction (upval), DispatchFunction (upval), Object (upval), CreateEmptyTestResultFunction (upval)
			local v1 = PromiseModule.resolve(DefaultFunction1()):expect()
			local NumFailingTests = 0
			local NumPassingTests = 0
			local NumPendingTests = 0
			local NumTodoTests = 0
			local MapResult = Array.map(v1.testResults, function(p2)
				-- upvalues: NumPendingTests (ref), NumTodoTests (ref), NumFailingTests (ref), NumPassingTests (ref), Array (upval), ROOTDESCRIBEBLOCKNAME (upval), Boolean (upval)
				local Status = nil
				if p2.status == "skip" then
					Status = "pending"
					NumPendingTests += 1
				elseif p2.status == "todo" then
					Status = "todo"
					NumTodoTests += 1
				elseif #p2.errors == 0 then
					Status = "passed"
					NumPassingTests += 1
				else
					Status = "failed"
					NumFailingTests += 1
				end
				local FilterResult = Array.filter(p2.testPath, function(ROOTDESCRIBEBLOCKNAME1): boolean
					-- upvalues: ROOTDESCRIBEBLOCKNAME (upval)
					return ROOTDESCRIBEBLOCKNAME1 ~= ROOTDESCRIBEBLOCKNAME
				end)
				local Removed = table.remove(FilterResult)
				
				return {
					numPassingAsserts = 0,
					ancestorTitles = FilterResult,
					duration = p2.duration,
					failureDetails = p2.errorsDetailed,
					failureMessages = p2.errors,
					fullName = if Boolean.toJSBoolean(Removed) then Array.join(Array.concat(FilterResult, Removed), " ") else Array.join(FilterResult, " "),
					invocations = p2.invocations,
					location = p2.location,
					retryReasons = p2.retryReasons,
					status = Status,
					title = p2.testPath[#p2.testPath]
				}
			end)
			local FormatResultsErrorsResult = FormatResultsErrorsFunction(MapResult, Config, GlobalConfig, TestPath)
			local TestExecError = nil
			
			if #v1.unhandledErrors ~= 0 then
				TestExecError = {
					message = "",
					stack = Array.join(v1.unhandledErrors, "\n")
				}
				FormatResultsErrorsResult = (Boolean.toJSBoolean(FormatResultsErrorsResult) and FormatResultsErrorsResult or "") .. "\n\n" .. Array.join(Array.map(v1.unhandledErrors, function(p2)
					-- upvalues: FormatExecErrorFunction (upval), Config (upval), GlobalConfig (upval)
					return FormatExecErrorFunction(p2, Config, GlobalConfig)
				end), "\n")
			end
			DispatchFunction({ name = "teardown" }):expect()
			
			return Object.assign({}, CreateEmptyTestResultFunction(), {
				console = Object.None,
				displayName = Config.displayName,
				failureMessage = FormatResultsErrorsResult,
				numFailingTests = NumFailingTests,
				numPassingTests = NumPassingTests,
				numPendingTests = NumPendingTests,
				numTodoTests = NumTodoTests,
				testExecError = TestExecError,
				testFilePath = TestPath,
				testResults = MapResult
			})
		end)
	end
}

Callback = function(NewResult)
	return function(_, p1)
		-- upvalues: NewResult (copy)
		if p1.name == "test_retry" then
			NewResult:clear()
		end
	end
end

EventHandler = function(_, p1)
	-- upvalues: PromiseModule (copy), SetStateFunction (copy), GetTestIDFunction (copy), Callback1 (ref), Callback2 (ref)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: p1 (copy), SetStateFunction (upval), GetTestIDFunction (upval), Callback1 (upval), Callback2 (upval)
		if p1.name == "test_start" then
			SetStateFunction({ currentTestName = GetTestIDFunction(p1.test) })
			
			return
		end
		if p1.name == "test_done" then
			Callback1(p1.test)
			Callback2(p1.test)
			
			return
		end
	end)
end

Callback2 = function(Test)
	-- upvalues: ExtractExpectedAssertionsErrorsFunction (copy), Array (copy)
	Test.errors = Array.concat(Test.errors, (Array.map(ExtractExpectedAssertionsErrorsFunction(), function(p1)
		return p1.error
	end)))
end

Callback1 = function(Test)
	-- upvalues: GetStateFunction1 (copy), SetStateFunction (copy), Array (copy)
	local SuppressedErrors = GetStateFunction1().suppressedErrors
	SetStateFunction({ suppressedErrors = {} })
	
	if #SuppressedErrors ~= 0 then
		Test.errors = Array.concat(Test.errors, SuppressedErrors)
	end
end

return JestAdapterInitModule