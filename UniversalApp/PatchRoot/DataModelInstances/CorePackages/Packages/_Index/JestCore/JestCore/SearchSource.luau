local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local PromiseModule = require(Parent.Promise)
local RegExpModule = require(Parent.RegExp)
local _ = require(Parent.JestTestResult)
local _ = require(Parent.JestTypes)
local _ = require(Parent.JestRuntime)
local JestUtilModule = require(Parent.JestUtil)
local GlobsToMatcherFunction = JestUtilModule.globsToMatcher
local TestPathPatternToRegExpFunction = JestUtilModule.testPathPatternToRegExp
local _ = require(script.Parent.types)
local _ = require(Parent.JestTypes)
local GetRelativePathFunction = require(Parent.RobloxShared).getRelativePath
local CoreScriptSyncServiceDataModelService = require(Parent.RobloxShared).getDataModelService("CoreScriptSyncService")

local function getAllFiles(Context)
	-- upvalues: Array (copy), CoreScriptSyncServiceDataModelService (copy), GetRelativePathFunction (copy)
	return Array.map(Array.filter(Context.config.rootDir:GetDescendants(), function(ModuleScript)
		return ModuleScript:isA("ModuleScript")
	end), function(Script1)
		-- upvalues: CoreScriptSyncServiceDataModelService (upval), GetRelativePathFunction (upval), Context (copy)
		local ScriptFilePath = if CoreScriptSyncServiceDataModelService then CoreScriptSyncServiceDataModelService:GetScriptFilePath(Script1) else nil
		
		if typeof(ScriptFilePath) ~= "string" then
			ScriptFilePath = GetRelativePathFunction(Script1, Context.config.rootDir)
		end
		return { path = ScriptFilePath, script = Script1 }
	end)
end

local function _(p1)
	-- upvalues: Array (copy), RegExpModule (copy)
	local MapResult = Array.map(p1, function(p2)
		-- upvalues: RegExpModule (upval)
		return RegExpModule(p2)
	end)
	
	return function(p2)
		-- upvalues: Array (upval), MapResult (copy)
		return Array.some(MapResult, function(p3)
			-- upvalues: p2 (copy)
			p3.lastIndex = 0
			
			return (p3:test(p2))
		end)
	end
end

local _ = function(Context, p1)
	-- upvalues: Array (copy)
	return Array.map(p1, function(p2)
		-- upvalues: Context (copy)
		return {
			duration = nil,
			context = Context,
			path = p2.path,
			script = p2.script
		}
	end)
end

local Module = {}
Module.__index = Module

function Module.new(_context)
	-- upvalues: Module (copy), GlobsToMatcherFunction (copy), RegExpModule (copy), Array (copy)
	local self = setmetatable({}, Module)
	self._testPathCases = {}
	local Config = _context.config
	self._context = _context
	self._dependencyResolver = nil
	
	if #Config.testMatch > 0 then
		for i, value in Config.testMatch do
			Config.testMatch[i] = value .. "?(.lua|.luau)"
		end
		table.insert(self._testPathCases, {
			stat = "testMatch",
			isMatch = GlobsToMatcherFunction(Config.testMatch)
		})
	end
	if #Config.testPathIgnorePatterns > 0 then
		table.insert(self._testPathCases, {
			stat = "testPathIgnorePatterns",
			isMatch = function(p1): boolean
				-- upvalues: Config (copy), RegExpModule (upval)
				for _, testPathIgnorePattern in Config.testPathIgnorePatterns do
					if RegExpModule(testPathIgnorePattern):test(p1) then
						return false
					end
				end
				return true
			end
		})
	end
	if #Config.testRegex > 0 then
		local MapResult = Array.map(Config.testRegex, function(p1)
			-- upvalues: RegExpModule (upval)
			return RegExpModule(p1)
		end)
		table.insert(self._testPathCases, {
			stat = "testRegex",
			isMatch = function(p1)
				-- upvalues: Array (upval), MapResult (copy)
				return Array.some(MapResult, function(p2)
					-- upvalues: p1 (copy)
					p2.lastIndex = 0
					
					return (p2:test(p1))
				end)
			end
		})
	end
	return self
end

function Module:_filterTestPathsWithStats(MapResult, p1)
	-- upvalues: Array (copy), Boolean (copy), TestPathPatternToRegExpFunction (copy)
	local config = {
		stats = {
			roots = 0,
			testMatch = 0,
			testPathIgnorePatterns = 0,
			testRegex = 0
		},
		tests = {},
		total = #MapResult
	}
	local FromResult = Array.from(self._testPathCases)
	
	if p1 ~= nil and Boolean.toJSBoolean(p1) then
		local TestPathPatternToRegExpResult = TestPathPatternToRegExpFunction(p1)
		table.insert(FromResult, {
			stat = "testPathPattern",
			isMatch = function(p2)
				-- upvalues: TestPathPatternToRegExpResult (copy)
				return TestPathPatternToRegExpResult:test(p2)
			end
		})
		config.stats.testPathPattern = 0
	end
	config.tests = Array.filter(MapResult, function(p2): boolean
		-- upvalues: FromResult (copy), config (copy)
		local Flag = true
		
		for _, value in FromResult do
			local Stat = value.stat
			
			if value.isMatch(p2.path) then
				config.stats[Stat] = config.stats[Stat] or 0
				local Stats = config.stats
				Stats[Stat] += 1
			else
				Flag = false
			end
		end
		return Flag
	end)
	
	return config
end

function Module:_getAllTestPaths(p2)
	-- upvalues: getAllFiles (copy), Array (copy)
	local Context = self._context
	
	return self:_filterTestPathsWithStats(Array.map(getAllFiles(self._context), function(p3)
		-- upvalues: Context (copy)
		return {
			duration = nil,
			context = Context,
			path = p3.path,
			script = p3.script
		}
	end), p2)
end

function Module:isTestFilePath(p2)
	-- upvalues: Array (copy)
	return Array.every(self._testPathCases, function(p3)
		-- upvalues: p2 (copy)
		return p3.isMatch(p2)
	end)
end

function Module:findMatchingTests(TestPathPattern)
	return self:_getAllTestPaths(TestPathPattern)
end

function Module._getTestPaths(p2, p3, _)
	-- upvalues: PromiseModule (copy)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: p3 (copy), p2 (copy)
		return if p3.testPathPattern == nil then { tests = {} } else p2:findMatchingTests(p3.testPathPattern)
	end)
end

function Module.getTestPaths(p2, p3, p4, _)
	-- upvalues: PromiseModule (copy)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: p2 (copy), p3 (copy), p4 (copy)
		return (p2:_getTestPaths(p3, p4):expect())
	end)
end

return { default = Module }