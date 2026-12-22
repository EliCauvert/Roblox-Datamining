local Parent = script.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Error1 = LuauPolyfillModule.Error
local Set = LuauPolyfillModule.Set
local SymbolModule = require(Parent.Symbol)
local GlobalMocker = require(Parent.JestMockGenv).GlobalMocker
local _ = require(Parent.JestTypes)
local DataModelMocker = require(Parent.JestMockRbx).DataModelMocker
local Module = {}
Module.__index = Module

function Module.new(_projectConfig)
	-- upvalues: Set (copy), DataModelMocker (copy), Module (copy)
	local config = {
		_invocationCallCounter = 1,
		_projectConfig = _projectConfig,
		_mocksOnObjectsMap = setmetatable({}, { __mode = "k" }),
		_mockState = {},
		_mockConfigRegistry = {},
		_spyState = Set.new(),
		dataModelMocker = DataModelMocker.new(),
		_dataModelProtector = function(_, _): boolean
			return true
		end
	}
	setmetatable(config, Module)
	
	return config
end

function Module:_ensureMockConfig(p1)
	local MockConfig = self._mockConfigRegistry[p1]
	
	if not MockConfig then
		MockConfig = self:_defaultMockConfig()
		self._mockConfigRegistry[p1] = MockConfig
	end
	return MockConfig
end

function Module:_ensureMockState(p1)
	local MockStateEntry = self._mockState[p1]
	
	if not MockStateEntry then
		MockStateEntry = self:_defaultMockState()
		self._mockState[p1] = MockStateEntry
	end
	if #MockStateEntry.calls > 0 then
		MockStateEntry.lastCall = MockStateEntry.calls[#MockStateEntry.calls]
	end
	return MockStateEntry
end

function Module:_defaultMockConfig()
	return {
		mockImpl = nil,
		mockName = "jest.fn()",
		specificMockImpls = {},
		specificReturnValues = {}
	}
end

function Module:_defaultMockState()
	return {
		calls = {},
		contexts = {},
		instances = {},
		invocationCallOrder = {},
		results = {}
	}
end

function Module:_makeComponent(p1, Callback)
	-- upvalues: SymbolModule (copy)
	if p1.type ~= "function" then
		error("Call to _makeComponent with non-function")
		
		return
	end
	local function v12(p2, ...)
		-- upvalues: self (copy), SymbolModule (upval)
		local Nils = { ... }
		local EnsureMockStateResult = self:_ensureMockState(p2)
		local EnsureMockConfigResult = self:_ensureMockConfig(p2)
		table.insert(EnsureMockStateResult.instances, p2)
		table.insert(EnsureMockStateResult.contexts, Nils[1])
		
		for i = 1, select("#", ...) do
			if Nils[i] == nil then
				Nils[i] = SymbolModule.for_("$$nil")
			end
		end
		table.insert(EnsureMockStateResult.calls, Nils)
		local config = { type = "incomplete", value = nil }
		table.insert(EnsureMockStateResult.results, config)
		table.insert(EnsureMockStateResult.invocationCallOrder, self._invocationCallCounter)
		self._invocationCallCounter += 1
		local Success, Result = pcall(function(p3)
			-- upvalues: EnsureMockConfigResult (copy)
			local Removed = table.remove(EnsureMockConfigResult.specificMockImpls, 1)
			
			if Removed == nil then
				Removed = EnsureMockConfigResult.mockImpl
			end
			return if Removed then Removed(unpack(p3)) else nil
		end, { ... })
		
		if not Success then
			config.type = "throw"
			config.value = Result
			error(Result)
		end
		config.type = "return"
		config.value = Result
		
		return Result
	end
	
	local self1 = setmetatable({}, { __call = v12 })
	self1._isMockFunction = true
	
	function self1.getMockImplementation()
		-- upvalues: self (copy), self1 (copy)
		return self:_ensureMockConfig(self1).mockImpl
	end
	
	if typeof(Callback) == "function" then
		self._spyState:add(Callback)
	end
	self._mockState[self1] = self._defaultMockState()
	self._mockConfigRegistry[self1] = self._defaultMockConfig()
	self1.mock = setmetatable({}, {
		__index = function(_, p3)
			-- upvalues: self (copy), self1 (copy)
			return self:_ensureMockState(self1)[p3]
		end
	})
	
	function self1.mockClear()
		-- upvalues: self (copy), self1 (copy)
		self._mockState[self1] = nil
		
		return self1
	end
	
	function self1.mockReset()
		-- upvalues: self1 (copy), self (copy)
		self1.mockClear()
		self._mockConfigRegistry[self1] = nil
		
		return self1
	end
	
	function self1.mockRestore()
		-- upvalues: self1 (copy), Callback (copy)
		self1.mockReset()
		
		return if Callback then Callback() else nil
	end
	
	function self1.mockImplementationOnce(p3)
		-- upvalues: self (copy), self1 (copy)
		table.insert(self:_ensureMockConfig(self1).specificMockImpls, p3)
		
		return self1
	end
	
	function self1.mockImplementation(MockImpl)
		-- upvalues: self (copy), self1 (copy)
		self:_ensureMockConfig(self1).mockImpl = MockImpl
		
		return self1
	end
	
	function self1.mockReturnValueOnce(p3)
		-- upvalues: self1 (copy)
		return self1.mockImplementationOnce(function()
			-- upvalues: p3 (copy)
			return p3
		end)
	end
	
	function self1.mockReturnValue(p3)
		-- upvalues: self1 (copy)
		return self1.mockImplementation(function()
			-- upvalues: p3 (copy)
			return p3
		end)
	end
	
	function self1.mockReturnThis()
		-- upvalues: self1 (copy)
		return self1.mockImplementation(function(_)
			-- upvalues: self1 (upval)
			return self1
		end)
	end
	
	function self1.mockName(MockName)
		-- upvalues: self (copy), self1 (copy)
		if MockName then
			self:_ensureMockConfig(self1).mockName = MockName
		end
		return self1
	end
	
	function self1.getMockName()
		-- upvalues: self (copy), self1 (copy)
		return self:_ensureMockConfig(self1).mockName or "jest.fn()"
	end
	
	function self1.new(...)
		-- upvalues: self1 (copy)
		self1(...)
		
		return self1
	end
	
	if p1.mockImpl then
		self1.mockImplementation(p1.mockImpl)
	end
	return self1, function(...)
		-- upvalues: v12 (copy), self1 (copy)
		return v12(self1, ...)
	end
end

function Module:_createMockFunction(p2, p3)
	return if p2.name then p3 else p3
end

function Module:isMockFunction(p2): boolean
	return typeof(p2) == "table" and p2._isMockFunction == true
end

function Module:fn(MockImpl)
	local Component, Component2 = self:_makeComponent({ length = 0, type = "function" })
	
	if MockImpl then
		Component.mockImplementation(MockImpl)
	end
	return Component, Component2
end

function Module:protectDataModel(_dataModelProtector)
	self._dataModelProtector = _dataModelProtector
end

function Module:spyOn(p2, Key)
	-- upvalues: Error1 (copy), GlobalMocker (copy)
	local ProjectConfig = self._projectConfig
	local MocksOnObjects = self._mocksOnObjectsMap[p2]
	
	if MocksOnObjects == nil then
		MocksOnObjects = {}
		self._mocksOnObjectsMap[p2] = MocksOnObjects
	end
	local IntoProxyResult = self.dataModelMocker:intoProxy(p2)
	
	if typeof(p2) == "Instance" or IntoProxyResult ~= nil then
		if ProjectConfig.mockDataModel then
			if typeof(Key) == "string" then
				if IntoProxyResult == nil or not self._dataModelProtector(IntoProxyResult.original, Key) then
					error(Error1.new(`Can't spy on {p31.Name}:{Key}() because it is not mockable.`))
				end
			else
				error(Error1.new("Method names must be strings when spying on instances."))
			end
		else
			error(Error1.new("Can't spy on instances - the `mockDataModel` setting is not enabled."))
		end
		if MocksOnObjects[Key] == nil then
			local Callback1 = nil
			local Component, Component2 = self:_makeComponent({ type = "function" }, function()
				-- upvalues: Callback1 (ref)
				Callback1()
			end)
			Callback1 = IntoProxyResult.controls:mockMethod(Key, Component2)
			MocksOnObjects[Key] = Component
			Component.mockImplementation(function(_, ...)
				-- upvalues: IntoProxyResult (copy), Key (copy)
				return IntoProxyResult.original[Key](IntoProxyResult.original, ...)
			end)
		end
		return MocksOnObjects[Key]
	elseif GlobalMocker:isMockGlobalLibrary(p2) then
		local AutomocksRefEntry = p2._automocksRef[Key]
		
		if typeof(AutomocksRefEntry) == "table" and AutomocksRefEntry._isGlobalAutomockFn then
			if AutomocksRefEntry._maybeMock == nil then
				error(Error1.new("globalEnv has not been initialised by Jest here"))
			end
		else
			error(Error1.new(("Cannot spy the %s property because it is not a function; %s given instead"):format(tostring(Key), (typeof(AutomocksRefEntry)))))
		end
		return AutomocksRefEntry._maybeMock
	else
		if typeof(p2) ~= "table" then
			error(Error1.new(("Cannot spyOn on a primitive value; %s given"):format((typeof(p2)))))
			
			return
		end
		if MocksOnObjects[Key] == nil then
			local Callback = p2[Key]
			local HasRawValue = rawget(p2, Key) ~= nil
			local Tbl = nil
			
			if typeof(Callback) == "table" then
				local Meta = getmetatable(Callback)
				
				if typeof(Meta) == "table" and Meta.__call ~= nil then
					Tbl = Meta
				end
			end
			local Component1, Component2_1 = self:_makeComponent({ type = "function" }, function()
				-- upvalues: p2 (copy), Key (copy), HasRawValue (copy), Callback (copy)
				p2[Key] = if HasRawValue then Callback else nil
			end)
			
			if typeof(Callback) == "function" then
				p2[Key] = if ProjectConfig.oldFunctionSpying then Component1 else Component2_1
				MocksOnObjects[Key] = Component1
				Component1.mockImplementation(function(...)
					-- upvalues: Callback (copy)
					return Callback(...)
				end)
			elseif Tbl == nil then
				error(Error1.new(("Cannot spy the %s property because it is not a function or callable table; %s given instead"):format(tostring(Key), (typeof(Callback)))))
			else
				local Success, Result = pcall(table.clone, Callback)
				
				if not Success then
					error(Error1.new(("Cannot spy the %s property because it cannot be cloned. (%s)"):format(tostring(Key), Result:match("protected metatable") or Result)))
				end
				local Copy = table.clone(Tbl)
				Copy.__call = Component2_1
				p2[Key] = setmetatable(Result, Copy)
				MocksOnObjects[Key] = Component1
				Component1.mockImplementation(function(...)
					-- upvalues: Tbl (ref)
					return Tbl.__call(...)
				end)
			end
		end
		return MocksOnObjects[Key]
	end
end

function Module:clearAllMocks()
	self._mockState = {}
end

function Module:resetAllMocks()
	self._mockConfigRegistry = {}
	self._mockState = {}
end

function Module:restoreAllMocks()
	-- upvalues: Set (copy)
	for _, value in self._spyState do
		value()
	end
	self._spyState = Set.new()
end

function Module:mocked(p2, _)
	return p2
end

function Module.mockGlobals(p2, p3, p4)
	assert(not p3.currentlyMocked, "Attempt to mock globals while they're already mocked")
	p3.currentlyMocked = true
	
	local function implement(Automocks, p5)
		-- upvalues: p2 (copy), implement (copy)
		for i, automock in Automocks do
			if automock._isGlobalAutomockFn then
				local Callback = p5[i]
				local Component = nil
				Component = p2:_makeComponent({ type = "function" }, function()
					-- upvalues: Component (ref), Callback (copy)
					Component.mockImplementation(function(...)
						-- upvalues: Callback (upval)
						return Callback(...)
					end)
				end)
				Component.mockImplementation(function(...)
					-- upvalues: Callback (copy)
					return Callback(...)
				end)
				automock._maybeUnmocked = Callback
				automock._maybeMock = Component
			else
				local Component = automock
				implement(Component, p5[i])
			end
		end
	end
	
	implement(p3.automocks, p4)
end

function Module:unmockGlobals(p5)
	p5.currentlyMocked = false
	
	local function unimplement(Automocks)
		-- upvalues: unimplement (copy)
		for _, automock in Automocks do
			if automock._isGlobalAutomockFn then
				automock._maybeUnmocked = nil
				automock._maybeMock = nil
			else
				unimplement(automock)
			end
		end
	end
	
	unimplement(p5.automocks)
end

return { ModuleMocker = Module }