local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Error1 = LuauPolyfillModule.Error
local Object = LuauPolyfillModule.Object
local Set = LuauPolyfillModule.Set
local WeakMap = LuauPolyfillModule.WeakMap
local PromiseModule = require(Parent.Promise)
local ChalkLuaModule = require(Parent.ChalkLua)
local ExitFunction = require(Parent.RobloxShared).nodeUtils.exit
local JestReportersModule = require(Parent.JestReporters)
local DefaultReporter = JestReportersModule.DefaultReporter
local GitHubActionsReporter = JestReportersModule.GitHubActionsReporter
local SummaryReporter = JestReportersModule.SummaryReporter
local VerboseReporter = JestReportersModule.VerboseReporter
local JestTestResultModule = require(Parent.JestTestResult)
local AddResultFunction = JestTestResultModule.addResult
local BuildFailureTestResultFunction = JestTestResultModule.buildFailureTestResult
local MakeEmptyAggregatedTestResultFunction = JestTestResultModule.makeEmptyAggregatedTestResult
local _ = require(Parent.JestTypes)
local FormatExecErrorFunction = require(Parent.JestMessageUtil).formatExecError
local _ = require(Parent.JestRunner)
local Default = require(script.Parent.ReporterDispatcher).default
local _ = require(script.Parent.TestWatcher)
local ShouldRunInBandFunction = require(script.Parent.testSchedulerHelper).shouldRunInBand
local _ = require(script.Parent.types)
local Module = nil
local Callback2 = nil
local Callback = nil
local Callback1 = nil
local TestSchedulerModule = {
	createTestScheduler = function(GlobalConfig, Context)
		-- upvalues: PromiseModule (copy), Module (ref)
		return PromiseModule.resolve():andThen(function()
			-- upvalues: Module (upval), GlobalConfig (copy), Context (copy)
			local NewModule = Module.new(GlobalConfig, Context)
			NewModule:_setupReporters():expect()
			
			return NewModule
		end)
	end
}
Module = {}
Module.__index = Module

function Module.new(GlobalConfig, _context)
	-- upvalues: Module (ref), Default (copy)
	local self = setmetatable({}, Module)
	self._context = _context
	self._dispatcher = Default.new()
	self._globalConfig = GlobalConfig
	
	return self
end

function Module:addReporter(NewResult)
	self._dispatcher:register(NewResult)
end

function Module:removeReporter(p1)
	self._dispatcher:unregister(p1)
end

function Module.scheduleTests(p1, p2, p3)
	-- upvalues: PromiseModule (copy), Set (copy), Array (copy), Callback (ref), Callback1 (ref), ShouldRunInBandFunction (copy), Error1 (copy), Boolean (copy), ChalkLuaModule (copy), AddResultFunction (copy), BuildFailureTestResultFunction (copy), FormatExecErrorFunction (copy), WeakMap (copy), Parent (copy), Object (copy), Callback2 (ref)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: p1 (copy), Set (upval), Array (upval), p2 (copy), Callback (upval), Callback1 (upval), ShouldRunInBandFunction (upval), PromiseModule (upval), p3 (copy), Error1 (upval), Boolean (upval), ChalkLuaModule (upval), AddResultFunction (upval), BuildFailureTestResultFunction (upval), FormatExecErrorFunction (upval), WeakMap (upval), Parent (upval), Object (upval), Callback2 (upval)
		local onResult = nil
		local Callback3 = nil
		
		local function v25(...)
			-- upvalues: p1 (upval)
			return p1._dispatcher:onTestFileStart(...)
		end
		
		local Durations = {}
		local NewSet = Set.new()
		Array.forEach(p2, function(p4)
			-- upvalues: NewSet (copy), Durations (copy)
			NewSet:add(p4.context)
			local Duration = p4.duration or 0
			
			if Duration > 0 then
				table.insert(Durations, Duration)
			end
		end)
		local CallbackResult = Callback(#p2)
		local Ceiled = math.ceil(Callback1(Durations, p1._globalConfig.maxWorkers) / 1000)
		local ShouldRunInBand = ShouldRunInBandFunction(p2, Durations, p1._globalConfig)
		
		onResult = function(p4, p5)
			-- upvalues: PromiseModule (upval), p3 (upval), Callback3 (ref), Error1 (upval), Boolean (upval), ChalkLuaModule (upval), AddResultFunction (upval), CallbackResult (copy), p1 (upval), NewSet (copy)
			return PromiseModule.resolve():andThen(function()
				-- upvalues: p3 (upval), PromiseModule (upval), p5 (copy), Callback3 (upval), p4 (copy), Error1 (upval), Boolean (upval), ChalkLuaModule (upval), AddResultFunction (upval), CallbackResult (upval), p1 (upval), NewSet (upval)
				if p3:isInterrupted() then
					return PromiseModule.resolve()
				elseif #p5.testResults == 0 then
					return Callback3(p4, {
						message = "Your test suite must contain at least one test.",
						stack = Error1.new("Your test suite must contain at least one test.").stack
					})
				elseif Boolean.toJSBoolean(p5.leaks) then
					local Text = ("%sYour test suite is leaking memory. Please ensure all references are cleaned.\n"):format((tostring(ChalkLuaModule.red:bold("EXPERIMENTAL FEATURE!\n")))) .. "\n" .. "There is a number of things that can leak memory:\n" .. "  - Async operations that have not finished (e.g. fs.readFile).\n" .. "  - Timers not properly mocked (e.g. setInterval, setTimeout).\n" .. "  - Keeping references to the global scope."
					
					return Callback3(p4, { message = Text, stack = Error1.new(Text).stack })
				else
					AddResultFunction(CallbackResult, p5)
					p1._dispatcher:onTestFileResult(p4, p5, CallbackResult):expect()
					
					return p1:_bailIfNeeded(NewSet, CallbackResult, p3)
				end
			end)
		end
		
		Callback3 = function(p4, p5)
			-- upvalues: PromiseModule (upval), p3 (upval), BuildFailureTestResultFunction (upval), FormatExecErrorFunction (upval), p1 (upval), AddResultFunction (upval), CallbackResult (copy)
			return PromiseModule.resolve():andThen(function()
				-- upvalues: p3 (upval), BuildFailureTestResultFunction (upval), p4 (copy), p5 (copy), FormatExecErrorFunction (upval), p1 (upval), AddResultFunction (upval), CallbackResult (upval)
				if not p3:isInterrupted() then
					local FailureTestResult = BuildFailureTestResultFunction(p4.path, p5)
					FailureTestResult.failureMessage = FormatExecErrorFunction(FailureTestResult.testExecError, p4.context.config, p1._globalConfig, p4.path)
					AddResultFunction(CallbackResult, FailureTestResult)
					p1._dispatcher:onTestFileResult(p4, FailureTestResult, CallbackResult):expect()
					
					return
				end
			end)
		end
		
		local function updateSnapshotState()
			-- upvalues: PromiseModule (upval), Array (upval), NewSet (copy), CallbackResult (copy), p1 (upval)
			return PromiseModule.resolve():andThen(function()
				-- upvalues: PromiseModule (upval), Array (upval), NewSet (upval), CallbackResult (upval), p1 (upval)
				Array.forEach(PromiseModule.all(Array.map(Array.from(NewSet), function(p4)
					-- upvalues: PromiseModule (upval)
					return PromiseModule.resolve():andThen(function()
						-- upvalues: p4 (copy)
						return { p4 }
					end)
				end)):expect(), function(_)
					-- upvalues: CallbackResult (upval), Array (upval)
					local config = { filesRemoved = 0, filesRemovedList = {} }
					local Snapshot = CallbackResult.snapshot
					Snapshot.filesRemoved += config.filesRemoved
					CallbackResult.snapshot.filesRemovedList = Array.concat(if CallbackResult.snapshot.filesRemovedList == nil then {} else CallbackResult.snapshot.filesRemovedList, config.filesRemovedList)
				end)
				local IsAll = p1._globalConfig.updateSnapshot == "all"
				CallbackResult.snapshot.didUpdate = IsAll
				CallbackResult.snapshot.failure = not IsAll and (CallbackResult.snapshot.unchecked > 0 or (CallbackResult.snapshot.unmatched > 0 or CallbackResult.snapshot.filesRemoved > 0))
			end)
		end
		
		p1._dispatcher:onRunStart(CallbackResult, {
			estimatedTime = Ceiled,
			showStatus = not Boolean.toJSBoolean(ShouldRunInBand)
		}):expect()
		local NewResults = {}
		local NewWeakMap = WeakMap.new()
		PromiseModule.all(Array.map(Array.from(NewSet), function(p4)
			-- upvalues: PromiseModule (upval), Boolean (upval), NewResults (copy), Parent (upval), p1 (upval), NewWeakMap (copy)
			return PromiseModule.resolve():andThen(function()
				-- upvalues: p4 (copy), Boolean (upval), NewResults (upval), Parent (upval), p1 (upval), NewWeakMap (upval)
				local Config = p4.config
				
				if not Boolean.toJSBoolean(NewResults[Config.runner]) then
					local NewResult = require(Parent.JestRunner).new(p1._globalConfig, {
						changedFiles = p1._context.changedFiles,
						sourcesRelatedToTestsInChangedFiles = p1._context.sourcesRelatedToTestsInChangedFiles
					})
					NewResults[Config.runner] = NewResult
					NewWeakMap:set(NewResult, p4)
				end
			end)
		end)):expect()
		local PartitionTestsResult = p1:_partitionTests(NewResults, p2)
		
		if PartitionTestsResult ~= nil then
			local Success, Result = pcall(function()
				-- upvalues: Object (upval), NewResults (copy), NewWeakMap (copy), Callback2 (upval), PartitionTestsResult (copy), ShouldRunInBand (copy), Boolean (upval), p3 (upval), v25 (copy), onResult (ref), Callback3 (ref)
				for _, value in Object.keys(NewResults) do
					local NewResult = NewResults[value]
					Callback2((NewWeakMap:get(NewResult)))
					NewResult:runTests(PartitionTestsResult[value], p3, v25, onResult, Callback3, {
						serial = ShouldRunInBand or Boolean.toJSBoolean(NewResult.isSerial)
					}):expect()
					NewResult:cleanup()
				end
			end)
			
			if not Success and not p3:isInterrupted() then
				error(Result)
			end
		end
		updateSnapshotState():expect()
		CallbackResult.wasInterrupted = p3:isInterrupted()
		p1._dispatcher:onRunComplete(NewSet, CallbackResult):expect()
		local HasErrors = p1._dispatcher:hasErrors()
		CallbackResult.success = not (not (CallbackResult.numFailedTests == 0 and CallbackResult.numRuntimeErrorTestSuites == 0) or (CallbackResult.snapshot.failure or HasErrors))
		
		return CallbackResult
	end)
end

function Module:_partitionTests(NewResults, Entry)
	-- upvalues: Object (copy), Array (copy), Boolean (copy)
	return if #Object.keys(NewResults) > 1 then Array.reduce(Entry, function(p4, p5)
		-- upvalues: Boolean (upval)
		local Runner = p5.context.config.runner
		
		if not Boolean.toJSBoolean(p4[Runner]) then
			p4[Runner] = {}
		end
		table.insert(p4[Runner], p5)
		
		return p4
	end, {}) elseif #Entry > 0 and Entry[1] ~= nil then Object.assign({}, { [Entry[1].context.config.runner] = Entry }) else nil
end

function Module._setupReporters(p4)
	-- upvalues: PromiseModule (copy), VerboseReporter (copy), DefaultReporter (copy), GitHubActionsReporter (copy), SummaryReporter (copy)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: p4 (copy), VerboseReporter (upval), DefaultReporter (upval), GitHubActionsReporter (upval), SummaryReporter (upval)
		local GlobalConfig = p4._globalConfig
		local Verbose = GlobalConfig.verbose
		local Flag = false
		
		for _, value in if GlobalConfig.reporters == nil then { { reporter = "default", options = {} } } else GlobalConfig.reporters do
			local ModuleScript = value
			local Options = {}
			
			if typeof(value) == "table" then
				ModuleScript = value.reporter
				Options = value.options
			end
			if typeof(ModuleScript) == "string" then
				if ModuleScript == "default" then
					Flag = true
					p4:addReporter(if Verbose then VerboseReporter.new(p4._globalConfig) else DefaultReporter.new(p4._globalConfig))
				elseif ModuleScript == "github-actions" then
					p4:addReporter(GitHubActionsReporter.new(p4._globalConfig))
				elseif ModuleScript == "summary" then
					Flag = true
				end
			elseif typeof(ModuleScript) == "Instance" and ModuleScript:IsA("ModuleScript") then
				p4:_addCustomReporter(ModuleScript, Options):expect()
			end
		end
		if Flag then
			p4:addReporter(SummaryReporter.new(p4._globalConfig))
		end
	end)
end

function Module._addCustomReporter(p5, ModuleScript, Options)
	-- upvalues: PromiseModule (copy), ChalkLuaModule (copy)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: ModuleScript (copy), p5 (copy), Options (copy), ChalkLuaModule (upval)
		local _, _, _ = xpcall(function()
			-- upvalues: ModuleScript (upval), p5 (upval), Options (upval)
			p5:addReporter(require(ModuleScript).new(p5._globalConfig, Options, p5._context))
		end, function(Err)
			-- upvalues: ChalkLuaModule (upval), ModuleScript (upval)
			Err.message = ("An error occurred while adding the reporter at path \"%s\".\n%s"):format(ChalkLuaModule.bold(ModuleScript), Err.message)
			error(Err)
		end)
	end)
end

function Module._bailIfNeeded(p5, NewResult, p6, p7)
	-- upvalues: PromiseModule (copy), ExitFunction (copy)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: p5 (copy), p6 (copy), p7 (copy), NewResult (copy), ExitFunction (upval)
		if p5._globalConfig.bail ~= 0 and p5._globalConfig.bail <= p6.numFailedTests then
			if p7:isWatchMode() then
				p7:setState({ interrupted = true })
				
				return
			end
			local Success, Result = pcall(function()
				-- upvalues: p5 (upval), NewResult (upval), p6 (upval)
				p5._dispatcher:onRunComplete(NewResult, p6):expect()
			end)
			ExitFunction(p5._globalConfig.testFailureExitCode)
			
			if not Success then
				error(Result)
			end
		end
	end)
end

Callback2 = function(GetResult, GlobalConfig)
	-- upvalues: Boolean (copy), Error1 (copy)
	if not Boolean.toJSBoolean(GetResult) then
		error(Error1.new(GlobalConfig))
	end
end

Callback = function(NumTotalTestSuites)
	-- upvalues: MakeEmptyAggregatedTestResultFunction (copy)
	local EmptyAggregatedTestResult = MakeEmptyAggregatedTestResultFunction()
	EmptyAggregatedTestResult.numTotalTestSuites = NumTotalTestSuites
	EmptyAggregatedTestResult.startTime = DateTime.now().UnixTimestampMillis
	EmptyAggregatedTestResult.success = false
	
	return EmptyAggregatedTestResult
end

Callback1 = function(Durations, MaxWorkers): number
	-- upvalues: Array (copy)
	if #Durations == 0 then
		return 0
	else
		local Largest = math.max(table.unpack(Durations))
		
		return if #Durations <= MaxWorkers then Largest else math.max(Array.reduce(Durations, function(p5, p6)
			return p5 + p6
		end) / MaxWorkers, Largest)
	end
end

return TestSchedulerModule