local Parent = script.Parent.Parent
local PromiseModule = require(Parent.Promise)
local GetRelativePathFunction = require(Parent.RobloxShared).getRelativePath
local CoreScriptSyncServiceDataModelService = require(Parent.RobloxShared).getDataModelService("CoreScriptSyncService")
local ChalkLuaModule = require(Parent.ChalkLua)
local JestConsoleModule = require(Parent.JestConsole)
local BufferedConsole = JestConsoleModule.BufferedConsole
local CustomConsole = JestConsoleModule.CustomConsole
local NullConsole = JestConsoleModule.NullConsole
local GetConsoleOutputFunction = JestConsoleModule.getConsoleOutput
local _ = require(Parent.JestEnvironment)
local _ = require(Parent.JestTestResult)
local _ = require(Parent.JestTypes)
local SetGlobalFunction = require(Parent.JestUtil).setGlobal
local _ = require(script.Parent.types)
local Writeable = require(Parent.RobloxShared).Writeable

local function _(p1, _)
	-- upvalues: ChalkLuaModule (copy)
	function p1:_log(_, p2)
		-- upvalues: ChalkLuaModule (upval)
		warn(("%s\nAttempted to log \"%s\"."):format(ChalkLuaModule.red(("%s Did you forget to wait for something async in your test?"):format(ChalkLuaModule.bold("Cannot log after tests are done."))), p2))
	end
end

local _ = function(p1, p2, p3, _, _, p4)
	-- upvalues: PromiseModule (copy), Parent (copy), Writeable (copy), GetConsoleOutputFunction (copy), BufferedConsole (copy), NullConsole (copy), CustomConsole (copy), SetGlobalFunction (copy), ChalkLuaModule (copy), CoreScriptSyncServiceDataModelService (copy), GetRelativePathFunction (copy)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: p3 (copy), Parent (upval), Writeable (upval), GetConsoleOutputFunction (upval), BufferedConsole (upval), p2 (copy), NullConsole (upval), CustomConsole (upval), p1 (copy), SetGlobalFunction (upval), p4 (copy), ChalkLuaModule (upval), CoreScriptSyncServiceDataModelService (upval), GetRelativePathFunction (upval), PromiseModule (upval)
		local TestEnvironment = p3.testEnvironment
		local RunnerFunction = require(Parent.JestCircus).runner
		local JestRuntimeModule = require(Parent.JestRuntime)
		local NewResult = Writeable.new()
		
		local function consoleFormatter(p5, p6)
			-- upvalues: GetConsoleOutputFunction (upval), BufferedConsole (upval), p3 (upval), p2 (upval)
			return GetConsoleOutputFunction(BufferedConsole.write({}, p5, p6, 4), p3, p2)
		end
		
		local NewResult1 = nil
		NewResult1 = if p2.silent then NullConsole.new(NewResult, NewResult, consoleFormatter) elseif p2.verbose then CustomConsole.new(NewResult, NewResult, consoleFormatter) else BufferedConsole.new()
		local NewResult2 = require(TestEnvironment).new(p3, { console = NewResult1, testPath = p1 })
		
		if typeof(NewResult2.getVmContext) ~= "function" then
			warn(("Test environment found at \"%s\" does not export a \"getVmContext\" method, which is mandatory from Jest 27. This method is a replacement for \"runScript\"."):format((tostring(TestEnvironment))))
			error(1)
		end
		SetGlobalFunction(NewResult2.global, "console", NewResult1)
		local NewJestRuntime = JestRuntimeModule.new(p3, p4)
		local UnixTimestampMillis = DateTime.now().UnixTimestampMillis
		
		for _, setupFile in p3.setupFiles do
			NewJestRuntime:requireModule(setupFile)
		end
		local Success, Result = pcall(function()
			-- upvalues: NewResult2 (copy), RunnerFunction (copy), p2 (upval), p3 (upval), NewJestRuntime (copy), p1 (upval), NewResult1 (ref), ChalkLuaModule (upval), UnixTimestampMillis (copy), CoreScriptSyncServiceDataModelService (upval), GetRelativePathFunction (upval), PromiseModule (upval)
			NewResult2:setup():expect()
			local v1 = nil
			local Success, Result = pcall(function()
				-- upvalues: v1 (ref), RunnerFunction (upval), p2 (upval), p3 (upval), NewResult2 (upval), NewJestRuntime (upval), p1 (upval)
				v1 = RunnerFunction(p2, p3, NewResult2, NewJestRuntime, p1):expect()
			end)
			
			if not Success then
				error(Result)
			end
			function NewResult1:_log(_, p5)
				-- upvalues: ChalkLuaModule (upval)
				warn(("%s\nAttempted to log \"%s\"."):format(ChalkLuaModule.red(("%s Did you forget to wait for something async in your test?"):format(ChalkLuaModule.bold("Cannot log after tests are done."))), p5))
			end
			
			local NewNumPassingTests = v1.numPassingTests + v1.numFailingTests + v1.numPendingTests + v1.numTodoTests
			local UnixTimestampMillis1 = DateTime.now().UnixTimestampMillis
			local UnixTimestampMillisDelta = UnixTimestampMillis1 - UnixTimestampMillis
			v1.perfStats = {
				["end"] = UnixTimestampMillis1,
				runtime = UnixTimestampMillisDelta,
				slow = p3.slowTestThreshold < UnixTimestampMillisDelta / 1000,
				start = UnixTimestampMillis
			}
			
			if CoreScriptSyncServiceDataModelService then
				v1.testFilePath = CoreScriptSyncServiceDataModelService:GetScriptFilePath(p1)
			else
				v1.testFilePath = GetRelativePathFunction(p1, p3.rootDir)
			end
			v1.console = NewResult1:getBuffer()
			v1.skipped = NewNumPassingTests == v1.numPendingTests
			v1.displayName = p3.displayName
			
			return PromiseModule.new(function(Callback)
				-- upvalues: v1 (ref)
				task.delay(0, function()
					-- upvalues: Callback (copy), v1 (upval)
					Callback(v1)
				end)
			end)
		end)
		NewJestRuntime:teardown()
		NewResult2:teardown():expect()
		
		if not Success then
			error(Result)
		end
		return Result
	end)
end

return function(TestPath, p5, p6, p7, p8, p9)
	-- upvalues: PromiseModule (copy), Parent (copy), Writeable (copy), GetConsoleOutputFunction (copy), BufferedConsole (copy), NullConsole (copy), CustomConsole (copy), SetGlobalFunction (copy), ChalkLuaModule (copy), CoreScriptSyncServiceDataModelService (copy), GetRelativePathFunction (copy)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: TestPath (copy), p5 (copy), p6 (copy), p7 (copy), p8 (copy), p9 (copy), PromiseModule (upval), Parent (upval), Writeable (upval), GetConsoleOutputFunction (upval), BufferedConsole (upval), NullConsole (upval), CustomConsole (upval), SetGlobalFunction (upval), ChalkLuaModule (upval), CoreScriptSyncServiceDataModelService (upval), GetRelativePathFunction (upval)
		local v1 = PromiseModule.resolve():andThen(function()
			-- upvalues: p6 (copy), Parent (upval), Writeable (upval), GetConsoleOutputFunction (upval), BufferedConsole (upval), p5 (copy), NullConsole (upval), CustomConsole (upval), TestPath (copy), SetGlobalFunction (upval), p9 (copy), ChalkLuaModule (upval), CoreScriptSyncServiceDataModelService (upval), GetRelativePathFunction (upval), PromiseModule (upval)
			local TestEnvironment = p6.testEnvironment
			local RunnerFunction = require(Parent.JestCircus).runner
			local JestRuntimeModule = require(Parent.JestRuntime)
			local NewResult = Writeable.new()
			
			local function consoleFormatter(p10, p11)
				-- upvalues: GetConsoleOutputFunction (upval), BufferedConsole (upval), p6 (upval), p5 (upval)
				return GetConsoleOutputFunction(BufferedConsole.write({}, p10, p11, 4), p6, p5)
			end
			
			local NewResult1 = nil
			NewResult1 = if p5.silent then NullConsole.new(NewResult, NewResult, consoleFormatter) elseif p5.verbose then CustomConsole.new(NewResult, NewResult, consoleFormatter) else BufferedConsole.new()
			local NewResult2 = require(TestEnvironment).new(p6, { console = NewResult1, testPath = TestPath })
			
			if typeof(NewResult2.getVmContext) ~= "function" then
				warn(("Test environment found at \"%s\" does not export a \"getVmContext\" method, which is mandatory from Jest 27. This method is a replacement for \"runScript\"."):format((tostring(TestEnvironment))))
				error(1)
			end
			SetGlobalFunction(NewResult2.global, "console", NewResult1)
			local NewJestRuntime = JestRuntimeModule.new(p6, p9)
			local UnixTimestampMillis = DateTime.now().UnixTimestampMillis
			
			for _, setupFile in p6.setupFiles do
				NewJestRuntime:requireModule(setupFile)
			end
			local Success, Result = pcall(function()
				-- upvalues: NewResult2 (copy), RunnerFunction (copy), p5 (upval), p6 (upval), NewJestRuntime (copy), TestPath (upval), NewResult1 (ref), ChalkLuaModule (upval), UnixTimestampMillis (copy), CoreScriptSyncServiceDataModelService (upval), GetRelativePathFunction (upval), PromiseModule (upval)
				NewResult2:setup():expect()
				local v2 = nil
				local Success, Result = pcall(function()
					-- upvalues: v2 (ref), RunnerFunction (upval), p5 (upval), p6 (upval), NewResult2 (upval), NewJestRuntime (upval), TestPath (upval)
					v2 = RunnerFunction(p5, p6, NewResult2, NewJestRuntime, TestPath):expect()
				end)
				
				if not Success then
					error(Result)
				end
				function NewResult1:_log(_, p10)
					-- upvalues: ChalkLuaModule (upval)
					warn(("%s\nAttempted to log \"%s\"."):format(ChalkLuaModule.red(("%s Did you forget to wait for something async in your test?"):format(ChalkLuaModule.bold("Cannot log after tests are done."))), p10))
				end
				
				local NewNumPassingTests = v2.numPassingTests + v2.numFailingTests + v2.numPendingTests + v2.numTodoTests
				local UnixTimestampMillis1 = DateTime.now().UnixTimestampMillis
				local UnixTimestampMillisDelta = UnixTimestampMillis1 - UnixTimestampMillis
				v2.perfStats = {
					["end"] = UnixTimestampMillis1,
					runtime = UnixTimestampMillisDelta,
					slow = p6.slowTestThreshold < UnixTimestampMillisDelta / 1000,
					start = UnixTimestampMillis
				}
				
				if CoreScriptSyncServiceDataModelService then
					v2.testFilePath = CoreScriptSyncServiceDataModelService:GetScriptFilePath(TestPath)
				else
					v2.testFilePath = GetRelativePathFunction(TestPath, p6.rootDir)
				end
				v2.console = NewResult1:getBuffer()
				v2.skipped = NewNumPassingTests == v2.numPendingTests
				v2.displayName = p6.displayName
				
				return PromiseModule.new(function(Callback)
					-- upvalues: v2 (ref)
					task.delay(0, function()
						-- upvalues: Callback (copy), v2 (upval)
						Callback(v2)
					end)
				end)
			end)
			NewJestRuntime:teardown()
			NewResult2:teardown():expect()
			
			if not Success then
				error(Result)
			end
			return Result
		end):expect()
		v1.leaks = false
		
		return v1
	end)
end