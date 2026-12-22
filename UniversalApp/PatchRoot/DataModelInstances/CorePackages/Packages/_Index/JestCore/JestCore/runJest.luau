local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local Set = LuauPolyfillModule.Set
local Console = LuauPolyfillModule.console
local Boolean = LuauPolyfillModule.Boolean
local PromiseModule = require(Parent.Promise)
local CustomConsole = require(Parent.JestConsole).CustomConsole
local JestTestResultModule = require(Parent.JestTestResult)
local FormatTestResultsFunction = JestTestResultModule.formatTestResults
local MakeEmptyAggregatedTestResultFunction = JestTestResultModule.makeEmptyAggregatedTestResult
local _ = require(Parent.JestTypes)
local _ = require(Parent.JestRuntime)
local Default = require(script.Parent.SearchSource).default
local CreateTestSchedulerFunction = require(script.Parent.TestScheduler).createTestScheduler
local _ = require(script.Parent.TestWatcher)
local DefaultFunction = require(script.Parent.getNoTestsFoundMessage).default
local _ = require(script.Parent.types)
local RobloxSharedModule = require(Parent.RobloxShared)
local NodeUtils = RobloxSharedModule.nodeUtils
local Process = NodeUtils.process
local ExitFunction = NodeUtils.exit
local JSON = NodeUtils.JSON
local EnsureDirectoryExistsFunction = RobloxSharedModule.ensureDirectoryExists
local GetDataModelServiceFunction = RobloxSharedModule.getDataModelService
local FileSystemService = GetDataModelServiceFunction("FileSystemService")
local CoreScriptSyncService = GetDataModelServiceFunction("CoreScriptSyncService")

local function _(p1, p2, _, p3, _, p4)
	-- upvalues: PromiseModule (copy), Array (copy), Object (copy)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: p2 (copy), p1 (copy), p3 (copy), p4 (copy), PromiseModule (upval), Array (upval), Object (upval)
		local v1 = p2:getTestPaths(p1, p3, p4):expect()
		local v2 = PromiseModule.all(Array.map(v1.tests, function(_)
			-- upvalues: PromiseModule (upval)
			return PromiseModule.resolve(true)
		end)):expect()
		local FilterResult = Array.filter(v1.tests, function(_, p5)
			-- upvalues: v2 (copy)
			return v2[p5]
		end)
		
		return Object.assign({}, v1, { allTests = #FilterResult, tests = FilterResult })
	end)
end

local _ = function(p1, p2)
	-- upvalues: PromiseModule (copy), FileSystemService (copy), Boolean (copy), EnsureDirectoryExistsFunction (copy), JSON (copy), FormatTestResultsFunction (copy), Process (copy)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: p2 (copy), p1 (copy), FileSystemService (upval), Boolean (upval), EnsureDirectoryExistsFunction (upval), JSON (upval), FormatTestResultsFunction (upval), Process (upval)
		local OutputFile = p2.outputFile
		local Json = p2.json
		local OnCompleteFunction: (any) -> () = p2.onComplete
		p1.openHandles = {}
		
		if Json then
			if OutputFile and FileSystemService and Boolean.toJSBoolean(OutputFile) then
				EnsureDirectoryExistsFunction(OutputFile)
				FileSystemService:WriteFile(OutputFile, JSON.stringify(FormatTestResultsFunction(p1)))
				Process.stdout:write(("Test results written to: %s\n"):format((tostring(OutputFile))))
			else
				Process.stdout:write(JSON.stringify(FormatTestResultsFunction(p1)))
			end
		end
		if OnCompleteFunction ~= nil then
			OnCompleteFunction(p1)
		end
	end)
end

local config = { firstRun = true, previousSuccess = true }

return {
	default = function(p1)
		-- upvalues: PromiseModule (copy), Array (copy), Default (copy), Object (copy), Set (copy), CoreScriptSyncService (copy), Console (copy), JSON (copy), MakeEmptyAggregatedTestResultFunction (copy), DefaultFunction (copy), CustomConsole (copy), ExitFunction (copy), CreateTestSchedulerFunction (copy), config (copy), FileSystemService (copy), Boolean (copy), EnsureDirectoryExistsFunction (copy), FormatTestResultsFunction (copy), Process (copy)
		local Contexts = p1.contexts
		local GlobalConfig = p1.globalConfig
		local OutputStream = p1.outputStream
		local TestWatcher = p1.testWatcher
		local StartRun = p1.startRun
		local _ = p1.changedFilesPromise
		local OnCompleteFunction = p1.onComplete
		local _ = p1.failedTestsCache
		local Filter = p1.filter
		
		return PromiseModule.resolve():andThen(function()
			-- upvalues: Array (upval), Contexts (copy), Default (upval), PromiseModule (upval), GlobalConfig (ref), OutputStream (copy), Filter (copy), Object (upval), Set (upval), CoreScriptSyncService (upval), Console (upval), JSON (upval), OnCompleteFunction (copy), MakeEmptyAggregatedTestResultFunction (upval), DefaultFunction (upval), CustomConsole (upval), ExitFunction (upval), CreateTestSchedulerFunction (upval), StartRun (copy), config (upval), TestWatcher (copy), FileSystemService (upval), Boolean (upval), EnsureDirectoryExistsFunction (upval), FormatTestResultsFunction (upval), Process (upval)
			local ConcatResult = {}
			local MapResult = Array.map(Contexts, function(p2)
				-- upvalues: Default (upval)
				return Default.new(p2)
			end)
			local v1 = PromiseModule.all(Array.map(Contexts, function(Context, p2)
				-- upvalues: PromiseModule (upval), MapResult (copy), GlobalConfig (upval), OutputStream (upval), Filter (upval), Array (upval), Object (upval), ConcatResult (ref)
				return PromiseModule.resolve():andThen(function()
					-- upvalues: MapResult (upval), p2 (copy), GlobalConfig (upval), OutputStream (upval), Filter (upval), PromiseModule (upval), Array (upval), Object (upval), ConcatResult (upval), Context (copy)
					local MapResultEntry = MapResult[p2]
					local GlobalConfig1 = GlobalConfig
					local v2 = nil
					local Matches = PromiseModule.resolve():andThen(function()
						-- upvalues: MapResultEntry (copy), GlobalConfig1 (copy), v2 (copy), Filter (copy), PromiseModule (upval), Array (upval), Object (upval)
						local v3 = MapResultEntry:getTestPaths(GlobalConfig1, v2, Filter):expect()
						local v4 = PromiseModule.all(Array.map(v3.tests, function(_)
							-- upvalues: PromiseModule (upval)
							return PromiseModule.resolve(true)
						end)):expect()
						local FilterResult = Array.filter(v3.tests, function(_, p3)
							-- upvalues: v4 (copy)
							return v4[p3]
						end)
						
						return Object.assign({}, v3, { allTests = #FilterResult, tests = FilterResult })
					end):expect()
					ConcatResult = Array.concat(ConcatResult, Matches.tests)
					
					return { context = Context, matches = Matches }
				end)
			end)):expect()
			
			if GlobalConfig.listTests then
				local FromResult = Array.from(Set.new(Array.map(ConcatResult, function(p2)
					-- upvalues: CoreScriptSyncService (upval)
					return if CoreScriptSyncService then CoreScriptSyncService:GetScriptFilePath(p2.script) else p2.path
				end)))
				
				if GlobalConfig.json then
					Console.log(JSON.stringify(FromResult))
				else
					Console.log(Array.join(FromResult, "\n"))
				end
				if OnCompleteFunction ~= nil then
					OnCompleteFunction(MakeEmptyAggregatedTestResultFunction())
				end
				return
			else
				if #ConcatResult > 0 then
					if #ConcatResult == 1 and GlobalConfig.silent ~= true and GlobalConfig.verbose ~= false then
						GlobalConfig = Object.freeze((Object.assign({}, GlobalConfig, { verbose = true })))
					end
				else
					local DefaultResult = DefaultFunction(v1, GlobalConfig)
					local _ = DefaultResult.exitWith0
					local Message = DefaultResult.message
					
					if GlobalConfig.passWithNoTests then
						CustomConsole.new(OutputStream, OutputStream):log(Message)
					else
						CustomConsole.new(OutputStream, OutputStream):error(Message)
						ExitFunction(1)
					end
				end
				local v2 = CreateTestSchedulerFunction(GlobalConfig, Object.assign({}, { startRun = StartRun }, config)):expect():scheduleTests(ConcatResult, TestWatcher):expect()
				local config1 = {
					collectHandles = nil,
					json = GlobalConfig.json,
					onComplete = OnCompleteFunction,
					outputFile = GlobalConfig.outputFile,
					outputStream = OutputStream
				}
				PromiseModule.resolve():andThen(function()
					-- upvalues: config1 (copy), v2 (copy), FileSystemService (upval), Boolean (upval), EnsureDirectoryExistsFunction (upval), JSON (upval), FormatTestResultsFunction (upval), Process (upval)
					local OutputFile = config1.outputFile
					local Json = config1.json
					local OnCompleteFunction: (any) -> () = config1.onComplete
					v2.openHandles = {}
					
					if Json then
						if OutputFile and FileSystemService and Boolean.toJSBoolean(OutputFile) then
							EnsureDirectoryExistsFunction(OutputFile)
							FileSystemService:WriteFile(OutputFile, JSON.stringify(FormatTestResultsFunction(v2)))
							Process.stdout:write(("Test results written to: %s\n"):format((tostring(OutputFile))))
						else
							Process.stdout:write(JSON.stringify(FormatTestResultsFunction(v2)))
						end
					end
					if OnCompleteFunction ~= nil then
						OnCompleteFunction(v2)
					end
				end):expect()
			end
		end)
	end
}