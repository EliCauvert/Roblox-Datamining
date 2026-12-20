local Parent = script.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Error1 = LuauPolyfillModule.Error
local Map = LuauPolyfillModule.Map
local Object = LuauPolyfillModule.Object
local PromiseModule = require(Parent.Promise)
local ChalkLuaModule = require(Parent.ChalkLua)
local _ = require(Parent.JestTypes)
local DefaultFunction = require(script.normalize).default
local DefaultFunction2 = require(script.readConfigFileAndSetRootDir).default
local DefaultFunction1 = require(script.resolveConfigPath).default
local IsJSONStringFunction = require(script.utils).isJSONString
local JSON = require(Parent.RobloxShared).nodeUtils.JSON
local GroupOptions = nil
local ensureNoDuplicateConfigs = nil

local function readConfig(p1, p2, p3, p4, _, p5: number, p6: boolean)
	-- upvalues: PromiseModule (copy), Error1 (copy), IsJSONStringFunction (copy), JSON (copy), Boolean (copy), DefaultFunction1 (copy), DefaultFunction2 (copy), DefaultFunction (copy), GroupOptions (ref)
	if p5 == nil then
		p5 = 1e999
	end
	if p6 == nil then
		p6 = false
	end
	return PromiseModule.resolve():andThen(function()
		-- upvalues: p3 (copy), Error1 (upval), IsJSONStringFunction (upval), p2 (copy), JSON (upval), Boolean (upval), p4 (copy), DefaultFunction1 (upval), p1 (copy), p6 (ref), DefaultFunction2 (upval), DefaultFunction (upval), p5 (ref), GroupOptions (upval)
		local v1 = nil
		local ConfigPath = nil
		
		if typeof(p3) == "Instance" or typeof(p3) == "string" then
			if IsJSONStringFunction(p2.config) then
				local ParseResult = nil
				
				if not pcall(function()
					-- upvalues: ParseResult (ref), JSON (upval), p2 (upval)
					ParseResult = JSON.parse(p2.config)
				end) then
					error(Error1.new("There was an error while parsing the `--config` argument as a JSON string."))
				end
				ParseResult.rootDir = Boolean.toJSBoolean(ParseResult.rootDir) and ParseResult.rootDir or p3
				v1 = ParseResult
			elseif p4 or typeof(p2.config) ~= "string" then
				ConfigPath = DefaultFunction1(p3, p1, p6)
				v1 = DefaultFunction2(ConfigPath):expect()
			else
				ConfigPath = DefaultFunction1(p2.config, p1, p6)
				v1 = DefaultFunction2(ConfigPath):expect()
			end
		else
			error(Error1.new("Jest: configuration as an object not supported yet"))
		end
		local v2 = DefaultFunction(v1, p2, ConfigPath, p5):expect()
		local HasDeprecationWarnings = v2.hasDeprecationWarnings
		local v3 = GroupOptions(v2.options)
		
		return {
			configPath = ConfigPath,
			globalConfig = v3.globalConfig,
			hasDeprecationWarnings = HasDeprecationWarnings,
			projectConfig = v3.projectConfig
		}
	end)
end

GroupOptions = function(Defaults)
	-- upvalues: Object (copy)
	return {
		globalConfig = Object.freeze({
			bail = Defaults.bail,
			changedSince = Defaults.changedSince,
			expand = Defaults.expand,
			filter = Defaults.filter,
			json = Defaults.json,
			listTests = Defaults.listTests,
			maxConcurrency = Defaults.maxConcurrency,
			maxWorkers = Defaults.maxWorkers,
			noStackTrace = Defaults.noStackTrace,
			nonFlagArgs = Defaults.nonFlagArgs,
			outputFile = Defaults.outputFile,
			passWithNoTests = Defaults.passWithNoTests,
			projects = Defaults.projects,
			reporters = Defaults.reporters,
			rootDir = Defaults.rootDir,
			runTestsByPath = Defaults.runTestsByPath,
			silent = Defaults.silent,
			skipFilter = Defaults.skipFilter,
			snapshotFormat = Defaults.snapshotFormat,
			stackDepth = Defaults.stackDepth,
			testFailureExitCode = Defaults.testFailureExitCode,
			testNamePattern = Defaults.testNamePattern,
			testPathPattern = Defaults.testPathPattern,
			testTimeout = Defaults.testTimeout,
			updateSnapshot = Defaults.updateSnapshot,
			verbose = Defaults.verbose
		}),
		projectConfig = Object.freeze({
			automock = Defaults.automock,
			clearMocks = Defaults.clearMocks,
			displayName = Defaults.displayName,
			id = Defaults.id,
			injectGlobals = Defaults.injectGlobals,
			mockDataModel = Defaults.mockDataModel,
			oldFunctionSpying = Defaults.oldFunctionSpying,
			resetMocks = Defaults.resetMocks,
			resetModules = Defaults.resetModules,
			restoreMocks = Defaults.restoreMocks,
			rootDir = Defaults.rootDir,
			roots = Defaults.roots,
			runner = Defaults.runner,
			runtime = Defaults.runtime,
			sandboxInjectedGlobals = Defaults.sandboxInjectedGlobals,
			setupFiles = Defaults.setupFiles,
			setupFilesAfterEnv = Defaults.setupFilesAfterEnv,
			slowTestThreshold = Defaults.slowTestThreshold,
			snapshotFormat = Defaults.snapshotFormat,
			snapshotSerializers = Defaults.snapshotSerializers,
			testEnvironment = Defaults.testEnvironment,
			testEnvironmentOptions = Defaults.testEnvironmentOptions,
			testLocationInResults = Defaults.testLocationInResults,
			testMatch = Defaults.testMatch,
			testPathIgnorePatterns = Defaults.testPathIgnorePatterns,
			testRegex = Defaults.testRegex,
			timers = Defaults.timers
		})
	}
end

ensureNoDuplicateConfigs = function(List, Projects)
	-- upvalues: Map (copy), ChalkLuaModule (copy), Array (copy), Error1 (copy)
	if #Projects <= 1 then return end
	local NewMap = Map.new()
	
	for _, value in List do
		local ConfigPath = value.configPath
		
		if NewMap:has(ConfigPath) then
			error(Error1.new((("Whoops! Two projects resolved to the same config path: %s:\n\n  Project 1: %s\n  Project 2: %s\n\nThis usually means that your %s config includes a directory that doesn't have any configuration recognizable by Jest. Please fix it.\n"):format(ChalkLuaModule.bold((tostring(ConfigPath))), ChalkLuaModule.bold((tostring(Projects[Array.findIndex(List, function(p1): boolean
				-- upvalues: value (copy)
				return p1 == value
			end)]))), tostring(ChalkLuaModule.bold((tostring(Projects[Array.findIndex(List, function(p1): boolean
				-- upvalues: NewMap (copy), ConfigPath (copy)
				return p1 == NewMap:get(ConfigPath)
			end)])))), (tostring(ChalkLuaModule.bold("\"projects\"")))))))
		end
		if ConfigPath ~= nil then
			NewMap:set(ConfigPath, value)
		end
	end
end

local JestConfig = {
	isJSONString = require(script.utils).isJSONString,
	normalize = require(script.normalize).default,
	defaults = require(script.Defaults).default,
	constants = require(script.constants),
	readConfig = readConfig,
	readConfigs = function(p1, p2, Projects)
		-- upvalues: PromiseModule (copy), Error1 (copy), IsJSONStringFunction (copy), JSON (copy), Boolean (copy), DefaultFunction1 (copy), DefaultFunction2 (copy), DefaultFunction (copy), GroupOptions (ref), Array (copy), readConfig (copy), ensureNoDuplicateConfigs (ref)
		return PromiseModule.resolve():andThen(function()
			-- upvalues: Projects (copy), p1 (copy), p2 (copy), PromiseModule (upval), Error1 (upval), IsJSONStringFunction (upval), JSON (upval), Boolean (upval), DefaultFunction1 (upval), DefaultFunction2 (upval), DefaultFunction (upval), GroupOptions (upval), Array (upval), readConfig (upval), ensureNoDuplicateConfigs (upval)
			local GlobalConfig = nil
			local HasDeprecationWarnings = nil
			local MapResult = {}
			local Projects1 = Projects
			local ConfigPath = nil
			
			if #Projects == 1 then
				local Project = Projects1[1]
				local v1: number? = nil
				local Flag: boolean? = nil
				
				if v1 == nil then
					v1 = 1e999
				end
				if Flag == nil then
					Flag = false
				end
				local v2 = nil
				local v3 = PromiseModule.resolve():andThen(function()
					-- upvalues: Project (copy), Error1 (upval), IsJSONStringFunction (upval), p2 (copy), JSON (upval), Boolean (upval), v2 (copy), DefaultFunction1 (upval), p1 (copy), Flag (ref), DefaultFunction2 (upval), DefaultFunction (upval), v1 (ref), GroupOptions (upval)
					local v4 = nil
					local ConfigPath = nil
					
					if typeof(Project) == "Instance" or typeof(Project) == "string" then
						if IsJSONStringFunction(p2.config) then
							local ParseResult = nil
							
							if not pcall(function()
								-- upvalues: ParseResult (ref), JSON (upval), p2 (upval)
								ParseResult = JSON.parse(p2.config)
							end) then
								error(Error1.new("There was an error while parsing the `--config` argument as a JSON string."))
							end
							ParseResult.rootDir = Boolean.toJSBoolean(ParseResult.rootDir) and ParseResult.rootDir or Project
							v4 = ParseResult
						elseif v2 or typeof(p2.config) ~= "string" then
							ConfigPath = DefaultFunction1(Project, p1, Flag)
							v4 = DefaultFunction2(ConfigPath):expect()
						else
							ConfigPath = DefaultFunction1(p2.config, p1, Flag)
							v4 = DefaultFunction2(ConfigPath):expect()
						end
					else
						error(Error1.new("Jest: configuration as an object not supported yet"))
					end
					local v5 = DefaultFunction(v4, p2, ConfigPath, v1):expect()
					local HasDeprecationWarnings = v5.hasDeprecationWarnings
					local v6 = GroupOptions(v5.options)
					
					return {
						configPath = ConfigPath,
						globalConfig = v6.globalConfig,
						hasDeprecationWarnings = HasDeprecationWarnings,
						projectConfig = v6.projectConfig
					}
				end):expect()
				ConfigPath = v3.configPath
				HasDeprecationWarnings = v3.hasDeprecationWarnings
				GlobalConfig = v3.globalConfig
				MapResult = { v3.projectConfig }
				
				if Boolean.toJSBoolean(if GlobalConfig.projects == nil then nil else #GlobalConfig.projects) then
					Projects1 = GlobalConfig.projects
				end
			end
			if #Projects1 > 0 then
				local IsProjectMatch = Projects1[1] == p1
				local v4 = PromiseModule.all(Array.map(Array.filter(Projects1, function(ModuleScript)
					return typeof(ModuleScript) ~= "Instance" or #ModuleScript:GetChildren() ~= 0 or ModuleScript:IsA("ModuleScript")
				end), function(p3, p4)
					-- upvalues: Projects1 (ref), IsProjectMatch (copy), readConfig (upval), p1 (upval), p2 (upval), ConfigPath (ref), p1 (copy)
					local v5: boolean = p4 == 1 and #Projects1 == 1
					
					return readConfig(p1, p2, p3, not (if v5 then IsProjectMatch else v5), if ConfigPath == nil then p1 else ConfigPath.Parent, p4, IsProjectMatch)
				end)):expect()
				ensureNoDuplicateConfigs(v4, Projects1)
				MapResult = Array.map(v4, function(p3)
					return p3.projectConfig
				end)
				
				if not HasDeprecationWarnings then
					HasDeprecationWarnings = Array.some(v4, function(p3)
						-- upvalues: Boolean (upval)
						return Boolean.toJSBoolean(p3.hasDeprecationWarnings)
					end)
				end
				if not Boolean.toJSBoolean(GlobalConfig) then
					GlobalConfig = v4[1].globalConfig
				end
			end
			if not Boolean.toJSBoolean(GlobalConfig) or not Boolean.toJSBoolean(#MapResult) then
				error(Error1.new("jest: No configuration found for any project."))
			end
			return {
				configs = MapResult,
				globalConfig = GlobalConfig,
				hasDeprecationWarnings = Boolean.toJSBoolean(HasDeprecationWarnings)
			}
		end)
	end
}
local GroupOptionsResult = GroupOptions(JestConfig.defaults)
JestConfig.globalDefaults = GroupOptionsResult.globalConfig
JestConfig.projectDefaults = GroupOptionsResult.projectConfig

return JestConfig