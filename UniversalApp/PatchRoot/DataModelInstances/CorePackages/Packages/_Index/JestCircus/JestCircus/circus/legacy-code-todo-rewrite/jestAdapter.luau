local Parent = script.Parent.Parent.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local PromiseModule = require(Parent.Promise)
local _ = require(Parent.JestEnvironment)
local _ = require(Parent.JestTestResult)
local _ = require(Parent.JestTypes)
local _ = require(Parent.JestRuntime)
local DeepCyclicCopyFunction = require(Parent.JestUtil).deepCyclicCopy
local JestAdapterInit = script.Parent.jestAdapterInit
local Callback = nil

local function jestAdapter(GlobalConfig, Config, Environment, p1, TestPath)
	-- upvalues: PromiseModule (copy), JestAdapterInit (copy), Boolean (copy), Callback (ref), DeepCyclicCopyFunction (copy)
	local STATESYM = p1:requireInternalModule(script.Parent.Parent.types).STATE_SYM
	
	return PromiseModule.resolve():andThen(function()
		-- upvalues: p1 (copy), JestAdapterInit (upval), Config (copy), Environment (copy), GlobalConfig (copy), TestPath (copy), Boolean (upval), Callback (upval), DeepCyclicCopyFunction (upval)
		local RequireInternalModuleResult = p1:requireInternalModule(JestAdapterInit)
		local RunAndTransformResultsToJestFormatFunction = RequireInternalModuleResult.runAndTransformResultsToJestFormat
		local v1 = RequireInternalModuleResult.initialize({
			config = Config,
			environment = Environment,
			globalConfig = GlobalConfig,
			localRequire = function(...)
				-- upvalues: p1 (upval)
				return p1:requireModule(...)
			end,
			setGlobalsForRuntime = function(...)
				-- upvalues: p1 (upval)
				p1:setGlobalsForRuntime(...)
			end,
			testPath = TestPath
		}):expect()
		local Globals = v1.globals
		local SnapshotState = v1.snapshotState
		Environment.fakeTimers:useFakeTimers()
		Globals.beforeEach(function()
			-- upvalues: Config (upval), p1 (upval), Boolean (upval), Environment (upval)
			if Config.resetModules then
				p1:resetModules()
			end
			if Config.clearMocks then
				p1:clearAllMocks()
			end
			if Config.resetMocks then
				p1:resetAllMocks()
				
				if Boolean.toJSBoolean(if Boolean.toJSBoolean(Config.fakeTimers.enableGlobally) then Config.fakeTimers.legacyFakeTimers else Config.fakeTimers.enableGlobally) then
					Environment.fakeTimers:useFakeTimers()
				end
			end
			if Config.restoreMocks then
				p1:restoreAllMocks()
			end
		end)
		
		for _, value in Config.setupFilesAfterEnv do
			p1:requireModule(value, nil, nil, nil, true)
		end
		p1:requireModule(TestPath, nil, nil, nil, true)
		local v2 = RunAndTransformResultsToJestFormatFunction({
			config = Config,
			globalConfig = GlobalConfig,
			testPath = TestPath
		}):expect()
		Callback(v2, SnapshotState)
		
		return DeepCyclicCopyFunction(v2, { keepPrototype = false })
	end):andThen(function(Result)
		-- upvalues: STATESYM (copy)
		_G[STATESYM] = nil
		
		return Result
	end, function(p2)
		-- upvalues: STATESYM (copy), PromiseModule (upval)
		_G[STATESYM] = nil
		
		return PromiseModule.reject(p2)
	end)
end

Callback = function(p2, SnapshotState)
	-- upvalues: Array (copy), Boolean (copy)
	Array.forEach(p2.testResults, function(p3)
		-- upvalues: SnapshotState (copy)
		local FullName = p3.fullName
		local Status = p3.status
		
		if Status == "pending" or Status == "failed" then
			SnapshotState:markSnapshotsAsCheckedForTest(FullName)
		end
	end)
	local UncheckedCount = SnapshotState:getUncheckedCount()
	local UncheckedKeys = SnapshotState:getUncheckedKeys()
	
	if Boolean.toJSBoolean(UncheckedCount) then
		SnapshotState:removeUncheckedKeys()
	end
	local SaveResult = SnapshotState:save()
	p2.snapshot.fileDeleted = SaveResult.deleted
	p2.snapshot.added = SnapshotState.added
	p2.snapshot.matched = SnapshotState.matched
	p2.snapshot.unmatched = SnapshotState.unmatched
	p2.snapshot.updated = SnapshotState.updated
	p2.snapshot.unchecked = if SaveResult.deleted then 0 else UncheckedCount
	p2.snapshot.uncheckedKeys = Array.from(UncheckedKeys)
end

return jestAdapter