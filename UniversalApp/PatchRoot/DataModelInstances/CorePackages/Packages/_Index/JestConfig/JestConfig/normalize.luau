local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Object = LuauPolyfillModule.Object
local Console = LuauPolyfillModule.console
local PromiseModule = require(Parent.Promise)
local Callback = nil
local RobloxSharedModule = require(Parent.RobloxShared)
local Process = RobloxSharedModule.nodeUtils.process
local GetRelativePathFunction = RobloxSharedModule.getRelativePath
local ChalkLuaModule = require(Parent.ChalkLua)
local _ = require(Parent.JestTypes)

local function replacePathSepForRegex(p1)
	return p1
end

local ClearLineFunction = require(Parent.JestUtil).clearLine

local function replacePathSepForGlob(p1)
	return p1
end

local ValidationError = require(Parent.JestValidate).ValidationError
local Default = require(script.Parent.Defaults).default
local ValidateReportersFunction = require(script.Parent.ReporterValidationErrors).validateReporters
local GetDisplayNameColorFunction = require(script.Parent.color).getDisplayNameColor
local DefaultFunction2 = require(script.Parent.getMaxWorkers).default
local DefaultFunction1 = require(script.Parent.setFromArgv).default
local UtilsModule = require(script.Parent.utils)
local BULLET = UtilsModule.BULLET
local DOCUMENTATIONNOTE = UtilsModule.DOCUMENTATION_NOTE
local DefaultFunction = require(script.Parent.validatePattern).default
local SValidationName: string = ("%sValidation Error"):format(BULLET)
local config = {
	default = true,
	summary = true,
	["github-actions"] = true
}

local function createConfigError(Message)
	-- upvalues: ValidationError (copy), SValidationName (copy), DOCUMENTATIONNOTE (copy)
	return ValidationError.new(SValidationName, Message, DOCUMENTATIONNOTE)
end

local function _(p1: Instance, p2)
	-- upvalues: createConfigError (copy), ChalkLuaModule (copy)
	if typeof(p1) ~= "Instance" then
		error(createConfigError(("  Directory %s in the %s option was not found."):format(ChalkLuaModule.bold((tostring(p1))), ChalkLuaModule.bold(p2))))
	end
end

local _ = function(p1)
	return p1
end

local _ = function(p1, _, _)
	-- upvalues: Boolean (copy), GetRelativePathFunction (copy)
	if not Boolean.toJSBoolean(p1.id) then
		p1.id = GetRelativePathFunction(p1.rootDir, nil)
	end
	if p1.setupFiles == nil then
		p1.setupFiles = {}
	end
	return p1
end

local function normalizeRootDir(p1)
	-- upvalues: Boolean (copy), createConfigError (copy), ChalkLuaModule (copy), Object (copy)
	if not Boolean.toJSBoolean(p1.rootDir) then
		error(createConfigError(("  Configuration option %s must be specified."):format(ChalkLuaModule.bold("rootDir"))))
	end
	local RootDir = p1.rootDir
	
	if typeof(RootDir) ~= "Instance" then
		error(createConfigError(("  Directory %s in the %s option was not found."):format(ChalkLuaModule.bold((tostring(RootDir))), ChalkLuaModule.bold("rootDir"))))
	end
	return Object.assign({}, p1, { rootDir = p1.rootDir })
end

local function normalizeReporters(p1)
	-- upvalues: Array (copy), ValidateReportersFunction (copy), config (copy)
	local Reporters = p1.reporters
	
	if Reporters and Array.isArray(Reporters) then
		ValidateReportersFunction(Reporters)
		p1.reporters = Array.map(Reporters, function(Reporter)
			-- upvalues: config (upval)
			local Reporter1 = if typeof(Reporter) == "table" then Reporter else { reporter = Reporter, options = {} }
			local Reporter2 = Reporter1.reporter
			
			if not config[Reporter2] then
				local Success, Result = pcall(function()
					-- upvalues: Reporter2 (copy)
					return (require(Reporter2))
				end)
				
				if not Success or not Result then
					error("Could not resolve a module for a custom reporter.\n" .. ("  Module name: %s\n"):format((tostring(Reporter2))))
				end
			end
			return Reporter1
		end)
		
		return p1
	else
		return p1
	end
end

local function buildTestPathPattern(p1)
	-- upvalues: Array (copy), DefaultFunction (copy), Callback (ref)
	local ConcatResult = {}
	
	if p1._ ~= nil then
		ConcatResult = Array.concat(ConcatResult, p1._)
	end
	if p1.testPathPattern ~= nil then
		ConcatResult = Array.concat(ConcatResult, p1.testPathPattern)
	end
	local v1 = Array.join(Array.map(ConcatResult, function(p2): string
		return (tostring(p2))
	end), "|")
	
	if DefaultFunction(v1) then
		return v1
	else
		Callback(v1)
		
		return ""
	end
end

Callback = function(p1)
	-- upvalues: ClearLineFunction (copy), Process (copy), Console (copy), ChalkLuaModule (copy)
	ClearLineFunction(Process.stdout)
	Console.log(ChalkLuaModule.red(("  Invalid testPattern %s supplied. "):format((tostring(p1))) .. "Running all tests instead."))
end

return {
	default = function(p1, p2, p3, p4)
		-- upvalues: PromiseModule (copy), normalizeReporters (copy), normalizeRootDir (copy), DefaultFunction1 (copy), Boolean (copy), GetRelativePathFunction (copy), Default (copy), Object (copy), Array (copy), replacePathSepForGlob (copy), replacePathSepForRegex (copy), ChalkLuaModule (copy), createConfigError (copy), GetDisplayNameColorFunction (copy), buildTestPathPattern (copy), DefaultFunction2 (copy)
		local v1 = if p4 == nil then 1e999 else p4
		
		return PromiseModule.resolve():andThen(function()
			-- upvalues: normalizeReporters (upval), normalizeRootDir (upval), DefaultFunction1 (upval), p1 (copy), p2 (copy), p3 (copy), v1 (copy), Boolean (upval), GetRelativePathFunction (upval), Default (upval), Object (upval), Array (upval), replacePathSepForGlob (upval), replacePathSepForRegex (upval), ChalkLuaModule (upval), createConfigError (upval), GetDisplayNameColorFunction (upval), buildTestPathPattern (upval), DefaultFunction2 (upval)
			local NormalizeRootDirResult = normalizeRootDir(DefaultFunction1(p1, p2))
			
			if not Boolean.toJSBoolean(NormalizeRootDirResult.id) then
				NormalizeRootDirResult.id = GetRelativePathFunction(NormalizeRootDirResult.rootDir, nil)
			end
			if NormalizeRootDirResult.setupFiles == nil then
				NormalizeRootDirResult.setupFiles = {}
			end
			local NormalizeReportersResult = normalizeReporters(NormalizeRootDirResult)
			NormalizeReportersResult.testEnvironment = NormalizeReportersResult.testEnvironment or Default.testEnvironment
			
			if NormalizeReportersResult.roots == nil and NormalizeReportersResult.testPathDirs ~= nil then
				NormalizeReportersResult.roots = NormalizeReportersResult.testPathDirs
				NormalizeReportersResult.testPathDirs = nil
			end
			if NormalizeReportersResult.roots == nil then
				NormalizeReportersResult.roots = { NormalizeReportersResult.rootDir }
			end
			local AssignResult = Object.assign({}, Default)
			Array.reduce(Object.keys(NormalizeReportersResult), function(MapResults, Key)
				-- upvalues: NormalizeReportersResult (copy), Array (upval), Boolean (upval), replacePathSepForGlob (upval), replacePathSepForRegex (upval), p2 (upval), ChalkLuaModule (upval), createConfigError (upval), GetDisplayNameColorFunction (upval)
				if Key == "resolver" then
					return MapResults
				end
				local MapResult = nil
				
				if Key == "setupFiles" or Key == "setupFilesAfterEnv" or Key == "snapshotSerializers" then
					local NormalizeReportersResultEntry = NormalizeReportersResult[Key]
					
					if NormalizeReportersResultEntry ~= nil then
						MapResult = Array.map(NormalizeReportersResultEntry, function(p5)
							-- upvalues: NormalizeReportersResult (upval)
							return if p5 == "<rootDir>" then NormalizeReportersResult.rootDir else p5
						end)
					end
				elseif Key == "modulePaths" or Key == "roots" then
					local NormalizeReportersResultEntry = NormalizeReportersResult[Key]
					
					if NormalizeReportersResultEntry ~= nil then
						MapResult = Array.map(NormalizeReportersResultEntry, function(p5)
							-- upvalues: NormalizeReportersResult (upval)
							return if p5 == "<rootDir>" then NormalizeReportersResult.rootDir else p5
						end)
					end
				elseif Key == "testPathIgnorePatterns" then
					MapResult = NormalizeReportersResult[Key]
				elseif Key == "projects" then
					MapResult = Array.reduce(Array.map(Boolean.toJSBoolean(NormalizeReportersResult[Key]) and NormalizeReportersResult[Key] or {}, function(p5)
						return p5
					end), function(p5, p6)
						-- upvalues: Array (upval)
						local t = {}
						
						return Array.concat(p5, if #t > 0 then t else { p6 })
					end, {})
				elseif Key == "moduleDirectories" or Key == "testMatch" then
					local NormalizeReportersResultEntry = NormalizeReportersResult[Key]
					MapResult = if NormalizeReportersResultEntry == nil then NormalizeReportersResultEntry elseif Array.isArray(NormalizeReportersResultEntry) then Array.map(NormalizeReportersResultEntry, replacePathSepForGlob) else NormalizeReportersResultEntry
				elseif Key == "testRegex" then
					local NormalizeReportersResultEntry = NormalizeReportersResult[Key]
					MapResult = if NormalizeReportersResultEntry == nil or not Boolean.toJSBoolean(NormalizeReportersResultEntry) then {} else Array.map(if Array.isArray(NormalizeReportersResultEntry) then NormalizeReportersResultEntry else { NormalizeReportersResultEntry }, replacePathSepForRegex)
				elseif Key == "bail" then
					local NormalizeReportersResultEntry = NormalizeReportersResult[Key]
					
					if typeof(NormalizeReportersResultEntry) == "boolean" then
						MapResult = if NormalizeReportersResultEntry then 1 else 0
					elseif typeof(NormalizeReportersResultEntry) == "string" then
						MapResult = 1
						table.insert(p2._, NormalizeReportersResultEntry)
					else
						MapResult = NormalizeReportersResult[Key]
					end
				elseif Key == "displayName" then
					local NormalizeReportersResultEntry = NormalizeReportersResult[Key]
					
					if typeof(NormalizeReportersResultEntry) == "table" then
						local Name = NormalizeReportersResultEntry.name
						local Color = NormalizeReportersResultEntry.color
						
						if not Boolean.toJSBoolean(Name) or not Boolean.toJSBoolean(Color) or typeof(Name) ~= "string" or typeof(Color) ~= "string" then
							error(createConfigError(("  Option \"%s\" must be of type:\n\n"):format(ChalkLuaModule.bold("displayName")) .. "  {\n" .. "    name: string;\n" .. "    color: string;\n" .. "  }\n"))
						end
						MapResult = NormalizeReportersResult[Key]
					else
						MapResult = {
							color = GetDisplayNameColorFunction(NormalizeReportersResult.runner),
							name = NormalizeReportersResultEntry
						}
					end
				elseif Key == "testTimeout" then
					if NormalizeReportersResult[Key] < 0 then
						error(createConfigError(("  Option \"%s\" must be a natural number."):format(ChalkLuaModule.bold("testTimeout"))))
					end
					MapResult = NormalizeReportersResult[Key]
				elseif Key == "automock" or Key == "cache" or Key == "changedSince" or Key == "changedFilesWithAncestor" or Key == "clearMocks" or Key == "collectCoverage" or Key == "coverageProvider" or Key == "coverageReporters" or Key == "coverageThreshold" or Key == "detectLeaks" or Key == "detectOpenHandles" or Key == "errorOnDeprecated" or Key == "expand" or Key == "extensionsToTreatAsEsm" or Key == "extraGlobals" or Key == "globals" or Key == "findRelatedTests" or Key == "forceCoverageMatch" or Key == "forceExit" or Key == "injectGlobals" or Key == "lastCommit" or Key == "listTests" or Key == "logHeapUsage" or Key == "maxConcurrency" or Key == "id" or Key == "noStackTrace" or Key == "stackDepth" or Key == "notify" or Key == "notifyMode" or Key == "mockDataModel" or Key == "onlyChanged" or Key == "onlyFailures" or Key == "outputFile" or Key == "oldFunctionSpying" or Key == "passWithNoTests" or Key == "replname" or Key == "reporters" or Key == "resetMocks" or Key == "resetModules" or Key == "restoreMocks" or Key == "rootDir" or Key == "runTestsByPath" or Key == "silent" or Key == "skipFilter" or Key == "skipNodeResolution" or Key == "slowTestThreshold" or Key == "snapshotFormat" or Key == "testEnvironment" or Key == "testEnvironmentOptions" or Key == "testFailureExitCode" or Key == "testLocationInResults" or Key == "testNamePattern" or Key == "testURL" or Key == "timers" or Key == "useStderr" or Key == "verbose" or Key == "watch" or Key == "watchAll" or Key == "watchman" then
					MapResult = NormalizeReportersResult[Key]
				end
				MapResults[Key] = MapResult
				
				return MapResults
			end, AssignResult)
			Array.forEach(AssignResult.roots, function(p5: Instance, p6)
				-- upvalues: createConfigError (upval), ChalkLuaModule (upval)
				local RootsName: string = ("roots[%s]"):format((tostring(p6)))
				
				if typeof(p5) ~= "Instance" then
					error(createConfigError(("  Directory %s in the %s option was not found."):format(ChalkLuaModule.bold((tostring(p5))), ChalkLuaModule.bold(RootsName))))
				end
			end)
			AssignResult.testPathPattern = buildTestPathPattern(p2)
			AssignResult.json = Boolean.toJSBoolean(p2.json)
			AssignResult.testFailureExitCode = tonumber(AssignResult.testFailureExitCode, 10) or 0
			AssignResult.updateSnapshot = if Boolean.toJSBoolean(p2.ci) and not p2.updateSnapshot then "none" elseif p2.updateSnapshot then "all" else "new"
			AssignResult.maxConcurrency = tonumber(AssignResult.maxConcurrency, 10) or 0
			AssignResult.maxWorkers = DefaultFunction2(p2, NormalizeReportersResult)
			
			if #AssignResult.testRegex > 0 and NormalizeReportersResult.testMatch ~= nil then
				error(createConfigError(("  Configuration options %s and"):format(ChalkLuaModule.bold("testMatch")) .. (" %s cannot be used together."):format(ChalkLuaModule.bold("testRegex"))))
			end
			if #AssignResult.testRegex > 0 and NormalizeReportersResult.testMatch == nil then
				AssignResult.testMatch = {}
			end
			if not Boolean.toJSBoolean(AssignResult.projects) then
				AssignResult.projects = {}
			end
			return { hasDeprecationWarnings = false, options = AssignResult }
		end)
	end
}