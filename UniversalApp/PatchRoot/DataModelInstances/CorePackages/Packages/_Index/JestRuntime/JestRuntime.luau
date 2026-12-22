local Parent = script.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfillModule.Boolean
local Error1 = LuauPolyfillModule.Error
local Map = LuauPolyfillModule.Map
local Object = LuauPolyfillModule.Object
local SymbolModule = require(Parent.Symbol)
local _ = require(Parent.JestTypes)
local ModuleMocker = require(Parent.JestMock).ModuleMocker
local JestMockGenvModule = require(Parent.JestMockGenv)
local GlobalMocker = JestMockGenvModule.GlobalMocker
local _ = require(script.types)
local _ = require(script._types)
local ResolveInstancePathModule = require(script.resolveInstancePath)
local _ = require(Parent.Expect)
local JestFakeTimersModule = require(Parent.JestFakeTimers)
local Success = pcall(debug.loadmodule, Instance.new("ModuleScript"))
local RETRYTIMES = SymbolModule.for_("RETRY_TIMES")
local LOGERRORSBEFORERETRY = SymbolModule.for_("LOG_ERRORS_BEFORE_RETRY")
local WAITBEFORERETRY = SymbolModule.for_("WAIT_BEFORE_RETRY")
local RETRYIMMEDIATELY = SymbolModule.for_("RETRY_IMMEDIATELY")
local JestRuntimeModule = {}
JestRuntimeModule.__index = JestRuntimeModule

function JestRuntimeModule.new(_config, _loadedModuleFns)
	-- upvalues: JestRuntimeModule (copy), JestFakeTimersModule (copy), Map (copy), ModuleMocker (copy), GlobalMocker (copy), JestMockGenvModule (copy)
	local self = setmetatable({}, JestRuntimeModule)
	self.isTornDown = false
	self._config = _config
	self._environment = { fakeTimersModern = JestFakeTimersModule.new() }
	self._explicitShouldMock = Map.new()
	self._explicitShouldMockModule = Map.new()
	self._internalModuleRegistry = Map.new()
	self._mockFactories = Map.new()
	self._mockRegistry = Map.new()
	self._loadedModuleFns = _loadedModuleFns
	self._moduleMocker = ModuleMocker.new(_config)
	self._moduleMocker:protectDataModel(function(DataModel, p1): boolean
		return DataModel:IsA("DataModel") and p1 == "GetService" or false
	end)
	self._globalMocker = GlobalMocker.new(JestMockGenvModule.MOCKABLE_GLOBALS)
	self._moduleMocker:mockGlobals(self._globalMocker, getfenv(0))
	self._isolatedModuleRegistry = nil
	self._isolatedMockRegistry = nil
	self._moduleRegistry = Map.new()
	self._shouldAutoMock = false
	self._shouldMockModuleCache = Map.new()
	self._fakeTimersImplementation = self._environment.fakeTimersModern
	self._jestObject = self:_createJestObjectFor(script)
	self._cleanupFns = {}
	
	return self
end

function JestRuntimeModule.requireModule(p1, Parent, Parent1, p2, _, p3)
	local Parent2 = if Parent1 == nil then Parent else Parent1
	
	if string.find(Parent2.Name, ".global$") then
		return require(Parent2)
	end
	local IsInternalModule = typeof(p2) == "table" and p2.isInternalModule ~= nil and p2.isInternalModule
	local InternalModuleRegistry = nil
	InternalModuleRegistry = if IsInternalModule then p1._internalModuleRegistry elseif p1._isolatedModuleRegistry == nil then p1._moduleRegistry else p1._isolatedModuleRegistry
	local GetResult = InternalModuleRegistry:get(Parent2)
	
	if GetResult then
		return GetResult.exports
	end
	local config = {
		loaded = false,
		exports = {},
		filename = Parent2,
		id = Parent2
	}
	InternalModuleRegistry:set(Parent2, config)
	local Success, Result = pcall(function()
		-- upvalues: p1 (copy), config (copy), Parent (copy), Parent2 (copy), Parent2 (copy), p2 (copy), InternalModuleRegistry (ref), p3 (copy)
		p1:_loadModule(config, Parent, Parent2, Parent2, p2, InternalModuleRegistry, p3)
	end)
	
	if not Success then
		InternalModuleRegistry:delete(Parent2)
		error(Result)
	end
	return config.exports
end

function JestRuntimeModule:requireInternalModule(p1, p2)
	return self:requireModule(p1, p2, { isInternalModule = true })
end

function JestRuntimeModule:requireActual(p1, p2)
	return self:requireModule(p1, p2, nil, true)
end

function JestRuntimeModule:requireMock(_, Parent)
	if self._isolatedMockRegistry ~= nil and self._isolatedMockRegistry:has(Parent) then
		return (self._isolatedMockRegistry:get(Parent))
	elseif self._mockRegistry:has(Parent) then
		return (self._mockRegistry:get(Parent))
	else
		local IsolatedMockRegistry = self._isolatedMockRegistry or self._mockRegistry
		
		if not self._mockFactories:has(Parent) then
			error("manual mocks not implemented yet")
			
			return
		end
		local v1 = self._mockFactories:get(Parent)()
		IsolatedMockRegistry:set(Parent, v1)
		
		return v1
	end
end

function JestRuntimeModule:_loadModule(p1, p2, Filename, _, p3, InternalModuleRegistry, p4)
	-- upvalues: Boolean (copy)
	self:_execModule(p1, p3, InternalModuleRegistry, if Boolean.toJSBoolean(Filename) then p2 else nil, p4)
	p1.loaded = true
end

function JestRuntimeModule:requireModuleOrMock(Expect)
	-- upvalues: Object (copy)
	if Expect == script or typeof(script.Parent) == "ModuleScript" and Expect == script.Parent then
		return require(Expect)
	end
	if string.find(Expect.Name, ".global$") then
		return require(Expect)
	end
	if Expect.Name == "JestGlobals" then
		return (Object.assign({}, self:getGlobalsFromEnvironment(), { jest = self._jestObject }))
	end
	local Success, Result = pcall(function()
		-- upvalues: self (copy), Expect (copy), Expect (copy)
		return if self:_shouldMock(Expect, Expect, self._explicitShouldMock, { conditions = nil }) then self:requireMock(Expect, Expect) else self:requireModule(Expect, Expect)
	end)
	
	if not Success then
		error(Result)
	end
	return Result
end

function JestRuntimeModule:isolateModules(Callback)
	-- upvalues: Error1 (copy), Map (copy)
	if self._isolatedModuleRegistry ~= nil or self._isolatedMockRegistry ~= nil then
		error(Error1.new("isolateModules cannot be nested inside another isolateModules."))
	end
	self._isolatedModuleRegistry = Map.new()
	self._isolatedMockRegistry = Map.new()
	local Success, Result = pcall(function()
		-- upvalues: Callback (copy)
		Callback()
	end)
	
	if self._isolatedModuleRegistry then
		self._isolatedModuleRegistry:clear()
	end
	if self._isolatedMockRegistry then
		self._isolatedMockRegistry:clear()
	end
	self._isolatedModuleRegistry = nil
	self._isolatedMockRegistry = nil
	
	if not Success then
		error(Result)
	end
end

function JestRuntimeModule:resetModules()
	if self._isolatedModuleRegistry then
		self._isolatedModuleRegistry:clear()
	end
	if self._isolatedMockRegistry then
		self._isolatedMockRegistry:clear()
	end
	self._isolatedModuleRegistry = nil
	self._isolatedMockRegistry = nil
	self._mockRegistry:clear()
	self._moduleRegistry:clear()
end

function JestRuntimeModule:setMock(_, p1, p2, p3)
	-- upvalues: Boolean (copy)
	if Boolean.toJSBoolean(if typeof(p3) == "table" then p3.virtual else nil) then
		error("virtual mocks not supported")
	end
	self._explicitShouldMock:set(p1, true)
	self._mockFactories:set(p1, p2)
end

function JestRuntimeModule:restoreAllMocks()
	self._moduleMocker:restoreAllMocks()
end

function JestRuntimeModule:resetAllMocks()
	self._moduleMocker:unmockGlobals(self._globalMocker)
	self._moduleMocker:resetAllMocks()
	self._moduleMocker:mockGlobals(self._globalMocker, getfenv(0))
end

function JestRuntimeModule:clearAllMocks()
	self._moduleMocker:clearAllMocks()
end

function JestRuntimeModule:teardown()
	-- upvalues: RETRYTIMES (copy), LOGERRORSBEFORERETRY (copy), WAITBEFORERETRY (copy), RETRYIMMEDIATELY (copy)
	_G[RETRYTIMES] = nil
	_G[LOGERRORSBEFORERETRY] = nil
	_G[WAITBEFORERETRY] = nil
	_G[RETRYIMMEDIATELY] = nil
	self._moduleMocker:unmockGlobals(self._globalMocker)
	self:restoreAllMocks()
	self:resetAllMocks()
	self:resetModules()
	self._internalModuleRegistry:clear()
	self._mockFactories:clear()
	self._shouldMockModuleCache:clear()
	self._explicitShouldMock:clear()
	self._explicitShouldMockModule:clear()
	
	for _, cleanupFn in ipairs(self._cleanupFns) do
		cleanupFn()
	end
	self.isTornDown = true
end

function JestRuntimeModule:_execModule(p1, p2, _, _, Enabled)
	-- upvalues: Success (copy), Error1 (copy), ResolveInstancePathModule (copy), Object (copy)
	local v1 = nil
	local v2 = nil
	local Filename = p1.filename
	local Callback = nil
	local LoadedModuleFnEntry = nil
	
	if self._loadedModuleFns and self._loadedModuleFns[Filename] then
		local LoadedModuleFn = self._loadedModuleFns[Filename]
		Callback = LoadedModuleFn[1]
		LoadedModuleFnEntry = LoadedModuleFn[2]
	else
		if Success then
			Callback, v1, v37 = debug.loadmodule(Filename)
		else
			Callback = loadstring(Filename.Source, Filename:GetFullName())
		end
		if Callback == nil then
			error(Error1.new(v1))
		end
		LoadedModuleFnEntry = getfenv(Callback)
		
		if self._loadedModuleFns then
			self._loadedModuleFns[Filename] = { Callback, LoadedModuleFnEntry, v2 }
		elseif v2 ~= nil then
			table.insert(self._cleanupFns, v2)
		end
	end
	local IsInternalModule = p2 ~= nil and p2.isInternalModule and p2.isInternalModule
	local Script1 = if Success then LoadedModuleFnEntry.script else Filename
	local Game = LoadedModuleFnEntry.game
	local Workspace = LoadedModuleFnEntry.workspace
	local Plugin = LoadedModuleFnEntry.plugin
	
	if self._config.mockDataModel then
		Game = self._moduleMocker.dataModelMocker:mockInstance(LoadedModuleFnEntry.game).spy
	end
	local RequireFunction = LoadedModuleFnEntry.require
	
	if RequireFunction and not self._nativeRequire then
		self._nativeRequire = RequireFunction
	end
	local self1 = setmetatable({
		script = Script1,
		game = Game,
		workspace = Workspace,
		plugin = Plugin,
		Game = Game,
		Workspace = Workspace,
		require = if IsInternalModule then function(p3)
			-- upvalues: ResolveInstancePathModule (upval), Script1 (copy), RequireFunction (copy), self (copy)
			if typeof(p3) == "string" then
				local ResolveInstancePathModuleResult = ResolveInstancePathModule(Script1, p3)
				
				if ResolveInstancePathModuleResult == nil then
					return RequireFunction(p3)
				end
				p3 = ResolveInstancePathModuleResult
			end
			return self:requireInternalModule(p3)
		end else function(p3)
			-- upvalues: ResolveInstancePathModule (upval), Script1 (copy), RequireFunction (copy), self (copy)
			if typeof(p3) == "string" then
				local ResolveInstancePathModuleResult = ResolveInstancePathModule(Script1, p3)
				
				if ResolveInstancePathModuleResult == nil then
					return RequireFunction(p3)
				end
				p3 = ResolveInstancePathModuleResult
			end
			return self:requireModuleOrMock(p3)
		end
	}, { __index = LoadedModuleFnEntry })
	
	if not IsInternalModule then
		Object.assign(self1, {
			delay = self._fakeTimersImplementation.delayOverride,
			tick = self._fakeTimersImplementation.tickOverride,
			time = self._fakeTimersImplementation.timeOverride,
			DateTime = self._fakeTimersImplementation.dateTimeOverride,
			os = self._fakeTimersImplementation.osOverride,
			task = self._fakeTimersImplementation.taskOverride
		})
	end
	local self11 = setmetatable({}, { __index = self1 })
	
	local function setupAutomocks(Automocks, p3, p4)
		-- upvalues: Error1 (upval), setupAutomocks (copy)
		for i, automock in Automocks do
			if automock._isGlobalAutomockFn then
				p4[i] = function(...)
					-- upvalues: automock (copy), Error1 (upval)
					if automock._maybeMock == nil then
						error(Error1.new("Code should not be running when globalEnv is uninitialised"))
					end
					return automock._maybeMock(...)
				end
			else
				local v3 = p3[i]
				local self = setmetatable({}, { __index = v3 })
				p4[i] = self
				setupAutomocks(automock, v3, self)
			end
		end
	end
	
	setupAutomocks(self._globalMocker.automocks, self1, self11)
	setfenv(Callback, self11)
	local Packed = table.pack(Callback())
	
	if Packed.n ~= 1 and Enabled ~= true then
		error(string.format("[Module Error]: %s did not return a valid result\n\tModuleScripts must return exactly one value", (tostring(Filename))))
	end
	p1.exports = Packed[1]
end

function JestRuntimeModule._shouldMock(p3, _, Parent, ExplicitShouldMock, _)
	return if ExplicitShouldMock:has(Parent) then ExplicitShouldMock:get(Parent) elseif p3._shouldAutoMock then not p3._shouldMockModuleCache:has(Parent) or p3._shouldMockModuleCache:get(Parent) else false
end

function JestRuntimeModule:_createJestObjectFor(p3)
	-- upvalues: ResolveInstancePathModule (copy), RETRYTIMES (copy), LOGERRORSBEFORERETRY (copy), WAITBEFORERETRY (copy), RETRYIMMEDIATELY (copy), Error1 (copy)
	local Callback = nil
	local v3 = nil
	
	local function unmock(p4)
		-- upvalues: p3 (copy), ResolveInstancePathModule (upval), self (copy), v3 (ref)
		if typeof(p4) == "string" then
			local ResolveInstancePathModuleResult = ResolveInstancePathModule(getfenv(2).script or p3, p4)
			
			if ResolveInstancePathModuleResult == nil then
				error(`cannot unmock non-Instance path "{p57}"`)
			end
			p4 = ResolveInstancePathModuleResult
		end
		self._explicitShouldMock:set(p4, false)
		
		return v3
	end
	
	local function mock(p4, p5, p6)
		-- upvalues: p3 (copy), ResolveInstancePathModule (upval), Callback (ref), self (copy), v3 (ref)
		if typeof(p4) == "string" then
			local ResolveInstancePathModuleResult = ResolveInstancePathModule(getfenv(2).script or p3, p4)
			
			if ResolveInstancePathModuleResult == nil then
				error(`cannot mock non-Instance path "{p58}"`)
			end
			p4 = ResolveInstancePathModuleResult
		end
		if p5 == nil then
			self._explicitShouldMock:set(p4, true)
			
			return v3
		else
			return Callback(p4, p5, p6)
		end
	end
	
	Callback = function(p4, p5, p6)
		-- upvalues: self (copy), p3 (copy), v3 (ref)
		self:setMock(p3, p4, p5, p6)
		
		return v3
	end
	
	local function _getFakeTimers()
		-- upvalues: self (copy)
		return self._fakeTimersImplementation
	end
	
	v3 = {
		advanceTimersByTime = function(p4)
			-- upvalues: _getFakeTimers (copy)
			return _getFakeTimers():advanceTimersByTime(p4)
		end,
		advanceTimersToNextTimer = function(p4)
			-- upvalues: _getFakeTimers (copy)
			return _getFakeTimers():advanceTimersToNextTimer(p4)
		end,
		getEngineFrameTime = function()
			-- upvalues: _getFakeTimers (copy)
			return _getFakeTimers():getEngineFrameTime()
		end,
		setEngineFrameTime = function(p4)
			-- upvalues: _getFakeTimers (copy)
			return _getFakeTimers():setEngineFrameTime(p4)
		end,
		clearAllMocks = function()
			-- upvalues: self (copy), v3 (ref)
			self:clearAllMocks()
			
			return v3
		end,
		clearAllTimers = function()
			-- upvalues: _getFakeTimers (copy)
			return _getFakeTimers():clearAllTimers()
		end,
		doMock = mock,
		dontMock = unmock,
		fn = function(...)
			-- upvalues: self (copy)
			return self._moduleMocker:fn(...)
		end,
		getRealSystemTime = function()
			-- upvalues: _getFakeTimers (copy), self (copy), Error1 (upval)
			local FakeTimers = _getFakeTimers()
			
			if FakeTimers == self._environment.fakeTimersModern then
				return FakeTimers:getRealSystemTime()
			else
				error(Error1.new("getRealSystemTime is not available when not using modern timers"))
			end
		end,
		getTimerCount = function()
			-- upvalues: _getFakeTimers (copy)
			return _getFakeTimers():getTimerCount()
		end,
		globalEnv = self._globalMocker.envObject,
		isMockFunction = self._moduleMocker.isMockFunction,
		isolateModules = function(p4)
			-- upvalues: self (copy), v3 (ref)
			self:isolateModules(p4)
			
			return v3
		end,
		mock = mock,
		requireActual = function(p4)
			-- upvalues: p3 (copy), ResolveInstancePathModule (upval), self (copy)
			if typeof(p4) == "string" then
				local ResolveInstancePathModuleResult = ResolveInstancePathModule(getfenv(2).script or p3, p4)
				
				if ResolveInstancePathModuleResult == nil then
					return self._nativeRequire(p4)
				end
				p4 = ResolveInstancePathModuleResult
			end
			return self:requireActual(p3, p4)
		end,
		resetAllMocks = function()
			-- upvalues: self (copy), v3 (ref)
			self:resetAllMocks()
			
			return v3
		end,
		resetModules = function()
			-- upvalues: self (copy), v3 (ref)
			self:resetModules()
			
			return v3
		end,
		restoreAllMocks = function()
			-- upvalues: self (copy), v3 (ref)
			self:restoreAllMocks()
			
			return v3
		end,
		retryTimes = function(p4, p5)
			-- upvalues: RETRYTIMES (upval), LOGERRORSBEFORERETRY (upval), WAITBEFORERETRY (upval), RETRYIMMEDIATELY (upval), v3 (ref)
			_G[RETRYTIMES] = p4
			_G[LOGERRORSBEFORERETRY] = if p5 then p5.logErrorsBeforeRetry else nil
			_G[WAITBEFORERETRY] = if p5 then p5.waitBeforeRetry else nil
			_G[RETRYIMMEDIATELY] = if p5 then p5.retryImmediately else nil
			
			return v3
		end,
		runAllTimers = function()
			-- upvalues: _getFakeTimers (copy)
			return _getFakeTimers():runAllTimers()
		end,
		runOnlyPendingTimers = function()
			-- upvalues: _getFakeTimers (copy)
			return _getFakeTimers():runOnlyPendingTimers()
		end,
		jestTimers = _getFakeTimers(),
		setMock = function(p4, p5)
			-- upvalues: Callback (ref)
			return Callback(p4, function()
				-- upvalues: p5 (copy)
				return p5
			end)
		end,
		setSystemTime = function(p4)
			-- upvalues: _getFakeTimers (copy), self (copy), Error1 (upval)
			local FakeTimers = _getFakeTimers()
			
			if FakeTimers == self._environment.fakeTimersModern then
				FakeTimers:setSystemTime(p4)
				
				return
			else
				error(Error1.new("setSystemTime is not available when not using modern timers"))
			end
		end,
		spyOn = function(...)
			-- upvalues: self (copy)
			return self._moduleMocker:spyOn(...)
		end,
		unmock = unmock,
		useFakeTimers = function()
			-- upvalues: self (copy), v3 (ref)
			self._fakeTimersImplementation:useFakeTimers()
			
			return v3
		end,
		useRealTimers = function()
			-- upvalues: _getFakeTimers (copy), v3 (ref)
			_getFakeTimers():useRealTimers()
			
			return v3
		end
	}
	
	return v3
end

function JestRuntimeModule:getGlobalsFromEnvironment()
	-- upvalues: Parent (copy)
	if self.jestGlobals then
		return table.clone(self.jestGlobals)
	else
		local RequireModuleOrMockResult = self:requireModuleOrMock(Parent.JestSnapshot)
		local RequireModuleOrMockResult1 = self:requireModuleOrMock(Parent.Expect)
		
		return {
			expect = RequireModuleOrMockResult1,
			expectExtended = RequireModuleOrMockResult1,
			jestSnapshot = {
				toMatchSnapshot = RequireModuleOrMockResult.toMatchSnapshot,
				toThrowErrorMatchingSnapshot = RequireModuleOrMockResult.toThrowErrorMatchingSnapshot
			}
		}
	end
end

function JestRuntimeModule:setGlobalsForRuntime(JestGlobals)
	self.jestGlobals = JestGlobals
end

return JestRuntimeModule