local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Error1 = LuauPolyfillModule.Error
local Console = LuauPolyfillModule.console
local PromiseModule = require(Parent.Promise)
local ChalkLuaModule = require(Parent.ChalkLua)
local _ = require(Parent.JestTestResult)
local _ = require(Parent.JestTypes)
local ReadConfigsFunction = require(Parent.JestConfig).readConfigs
local _ = require(Parent.JestRuntime)
local Default = require(script.Parent.TestWatcher).default
local FormatHandleErrorsFunction = require(script.Parent.collectHandles).formatHandleErrors
local DefaultFunction6 = require(script.Parent.getChangedFilesPromise).default
local DefaultFunction = require(script.Parent.getProjectNamesMissingWarning).default
local DefaultFunction3 = require(script.Parent.getSelectProjectsMessage).default
local DefaultFunction5 = require(script.Parent.lib.createContext).default
local DefaultFunction2 = require(script.Parent.lib.logDebugMessages).default
local DefaultFunction4 = require(script.Parent.pluralize).default
local DefaultFunction1 = require(script.Parent.runJest).default
local _ = require(script.Parent.types)
local PrintFunction = require(Parent.JestUtil).preRunMessage.print
local NodeUtils = require(Parent.RobloxShared).nodeUtils
local Process = NodeUtils.process
local ExitFunction = NodeUtils.exit
local Callback = nil
local Callback1 = nil
local CliModule = {
	runCLI = function(p1, p2, p3)
		-- upvalues: PromiseModule (copy), Boolean (copy), Process (copy), ReadConfigsFunction (copy), DefaultFunction2 (copy), ExitFunction (copy), DefaultFunction (copy), DefaultFunction3 (copy), Callback (ref), Error1 (copy), FormatHandleErrorsFunction (copy), DefaultFunction4 (copy), ChalkLuaModule (copy), Array (copy), Console (copy)
		return PromiseModule.resolve():andThen(function()
			-- upvalues: Boolean (upval), p2 (copy), Process (upval), ReadConfigsFunction (upval), p1 (copy), p3 (copy), DefaultFunction2 (upval), ExitFunction (upval), DefaultFunction (upval), DefaultFunction3 (upval), Callback (upval), PromiseModule (upval), Error1 (upval), FormatHandleErrorsFunction (upval), DefaultFunction4 (upval), ChalkLuaModule (upval), Array (upval), Console (upval)
			local Results = nil
			local Stderr = if Boolean.toJSBoolean(p2.json) or Boolean.toJSBoolean(p2.useStderr) then Process.stderr else Process.stdout
			local v1 = ReadConfigsFunction(p1, p2, p3):expect()
			local GlobalConfig = v1.globalConfig
			local Configs = v1.configs
			local HasDeprecationWarnings = v1.hasDeprecationWarnings
			
			if p2.debug then
				DefaultFunction2(GlobalConfig, Configs, Stderr)
			end
			if p2.showConfig then
				DefaultFunction2(GlobalConfig, Configs, Process.stdout)
				ExitFunction(0)
			end
			if Boolean.toJSBoolean(p2.selectProjects) then
				local DefaultResult = DefaultFunction(Configs, {
					ignoreProjects = p2.ignoreProjects,
					selectProjects = p2.selectProjects
				})
				
				if Boolean.toJSBoolean(DefaultResult) and DefaultResult then
					Stderr:write(DefaultResult)
				end
				Stderr:write(DefaultFunction3(Configs, {
					ignoreProjects = p2.ignoreProjects,
					selectProjects = p2.selectProjects
				}))
			end
			Callback(GlobalConfig, Configs, HasDeprecationWarnings, Stderr, function(p4)
				-- upvalues: Results (ref)
				Results = p4
			end):expect()
			
			if p2.watch or p2.watchAll then
				return PromiseModule.new(function() end)
			end
			if not Boolean.toJSBoolean(Results) then
				error(Error1.new("AggregatedResult must be present after test run is complete"))
			end
			local OpenHandles = Results.openHandles
			
			if OpenHandles ~= nil and #OpenHandles > 0 then
				local FormatHandleErrorsResult = FormatHandleErrorsFunction(OpenHandles, Configs[1])
				Console.error(ChalkLuaModule.red(("\nJest has detected the following %s potentially keeping Jest from exiting:\n\n"):format((DefaultFunction4("open handle", #FormatHandleErrorsResult, "s")))) .. Array.join(FormatHandleErrorsResult, "\n\n"))
			end
			return { globalConfig = GlobalConfig, results = Results }
		end)
	end
}

local function _(p1, _, _)
	-- upvalues: PromiseModule (copy), Array (copy), DefaultFunction5 (copy)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: PromiseModule (upval), Array (upval), p1 (copy), DefaultFunction5 (upval)
		return {
			contexts = PromiseModule.all(Array.map(p1, function(p2, _)
				-- upvalues: PromiseModule (upval), DefaultFunction5 (upval)
				return PromiseModule.resolve():andThen(function()
					-- upvalues: DefaultFunction5 (upval), p2 (copy)
					return DefaultFunction5(p2, nil)
				end)
			end)):expect()
		}
	end)
end

Callback = function(GlobalConfig, Configs, _, OutputStream, OnComplete)
	-- upvalues: PromiseModule (copy), DefaultFunction6 (copy), Boolean (copy), Array (copy), DefaultFunction5 (copy), Callback1 (ref)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: DefaultFunction6 (upval), GlobalConfig (copy), Configs (copy), Boolean (upval), PromiseModule (upval), OutputStream (copy), Array (upval), DefaultFunction5 (upval), Callback1 (upval), OnComplete (copy)
		local DefaultResult = DefaultFunction6(GlobalConfig, Configs)
		local Filter: ((any) -> any)? = nil
		
		if Boolean.toJSBoolean(GlobalConfig.filter) and not GlobalConfig.skipFilter then
			local FilterModule = require(GlobalConfig.filter)
			local Promise = if Boolean.toJSBoolean(FilterModule.setup) then PromiseModule.resolve():andThen(function()
				-- upvalues: FilterModule (copy)
				local Success, Result = pcall(function()
					-- upvalues: FilterModule (upval)
					FilterModule:setup():expect()
				end)
				
				return if Success then nil else Result
			end) else nil
			
			Filter = function(p1)
				-- upvalues: PromiseModule (upval), Promise (ref), Boolean (upval), FilterModule (copy)
				return PromiseModule.resolve():andThen(function()
					-- upvalues: Promise (upval), Boolean (upval), FilterModule (upval), p1 (copy)
					if Promise ~= nil then
						local v1 = Promise:expect()
						
						if Boolean.toJSBoolean(v1) then
							error(v1)
						end
					end
					return FilterModule(p1)
				end)
			end
		end
		local Configs1 = Configs
		Callback1(GlobalConfig, PromiseModule.resolve():andThen(function()
			-- upvalues: PromiseModule (upval), Array (upval), Configs1 (copy), DefaultFunction5 (upval)
			return {
				contexts = PromiseModule.all(Array.map(Configs1, function(p1, _)
					-- upvalues: PromiseModule (upval), DefaultFunction5 (upval)
					return PromiseModule.resolve():andThen(function()
						-- upvalues: DefaultFunction5 (upval), p1 (copy)
						return DefaultFunction5(p1, nil)
					end)
				end)):expect()
			}
		end):expect().contexts, OutputStream, OnComplete, DefaultResult, Filter):expect()
	end)
end

Callback1 = function(GlobalConfig, Contexts, OutputStream, OnComplete, ChangedFilesPromise, Filter)
	-- upvalues: PromiseModule (copy), PrintFunction (copy), DefaultFunction1 (copy), Default (copy)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: PromiseModule (upval), GlobalConfig (copy), PrintFunction (upval), OutputStream (copy), DefaultFunction1 (upval), ChangedFilesPromise (copy), Contexts (copy), Filter (copy), OnComplete (copy), Default (upval)
		local function startRun()
			-- upvalues: PromiseModule (upval), GlobalConfig (upval), PrintFunction (upval), OutputStream (upval), DefaultFunction1 (upval), ChangedFilesPromise (upval), Contexts (upval), Filter (upval), OnComplete (upval), startRun (copy), Default (upval)
			return PromiseModule.resolve():andThen(function()
				-- upvalues: GlobalConfig (upval), PrintFunction (upval), OutputStream (upval), DefaultFunction1 (upval), ChangedFilesPromise (upval), Contexts (upval), Filter (upval), OnComplete (upval), startRun (upval), Default (upval)
				if not GlobalConfig.listTests then
					PrintFunction(OutputStream)
				end
				return DefaultFunction1({
					failedTestsCache = nil,
					changedFilesPromise = ChangedFilesPromise,
					contexts = Contexts,
					filter = Filter,
					globalConfig = GlobalConfig,
					onComplete = OnComplete,
					outputStream = OutputStream,
					startRun = startRun,
					testWatcher = Default.new({ isWatchMode = false })
				})
			end)
		end
		
		return startRun()
	end)
end

return CliModule