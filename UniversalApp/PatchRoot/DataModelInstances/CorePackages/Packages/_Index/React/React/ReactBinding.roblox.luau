-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local Parent = script.Parent.Parent
local ReactGlobalsModule = require(Parent.ReactGlobals)
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local ReactSymbols = require(Parent.Shared).ReactSymbols
local _ = require(Parent.Shared)
local SymbolFunction = LuauPolyfillModule.Symbol
local CreateSignalRobloxModule = require(script.Parent["createSignal.roblox"])
local EnableAllocationTrims = require(Parent.Shared).ReactFeatureFlags.enableAllocationTrims
local BindingImpl = SymbolFunction("BindingImpl")
local Module = {}
local Metatable = {
	__index = {
		getValue = function(p1)
			-- upvalues: Module (copy)
			return Module.getValue(p1)
		end,
		map = function(p1, p2)
			-- upvalues: Module (copy)
			return Module.map(p1, p2)
		end
	},
	__tostring = function(p1): string
		return string.format("RoactBinding(%s)", (tostring(p1:getValue())))
	end
}
local Methods = {
	getValue = function(p1)
		return p1.value
	end,
	update = function(p1, Value)
		p1.value = Value
		local FireFunction: (any) -> () = p1.fire
		
		if FireFunction ~= nil then
			FireFunction(Value)
		end
	end,
	subscribe = function(p1, p2)
		-- upvalues: CreateSignalRobloxModule (copy)
		local SubscribeToSignalFunction = p1.subscribeToSignal
		
		if SubscribeToSignalFunction == nil then
			local SignalRobloxModule, SignalRobloxModule2 = CreateSignalRobloxModule()
			p1.fire = SignalRobloxModule2
			SubscribeToSignalFunction = SignalRobloxModule
			p1.subscribeToSignal = SubscribeToSignalFunction
		end
		return SubscribeToSignalFunction(p2)
	end
}
local Metatable1 = { __index = Methods }

function Module.update(p1, p2)
	-- upvalues: EnableAllocationTrims (copy), BindingImpl (copy), Metatable1 (copy), Methods (copy)
	if not EnableAllocationTrims then
		return p1[BindingImpl].update(p2)
	end
	local v1 = p1[BindingImpl]
	
	if getmetatable(v1) == Metatable1 then
		return Methods.update(v1, p2)
	else
		return v1.update(p2)
	end
end

function Module.subscribe(p1, p2)
	-- upvalues: EnableAllocationTrims (copy), BindingImpl (copy), Metatable1 (copy), Methods (copy)
	if not EnableAllocationTrims then
		return p1[BindingImpl].subscribe(p2)
	end
	local v1 = p1[BindingImpl]
	
	if getmetatable(v1) == Metatable1 then
		return Methods.subscribe(v1, p2)
	else
		return v1.subscribe(p2)
	end
end

function Module.getValue(p1)
	-- upvalues: BindingImpl (copy)
	return p1[BindingImpl]:getValue()
end

function Module.createWithoutUpdater(Value, _source)
	-- upvalues: Metatable1 (copy), ReactSymbols (copy), BindingImpl (copy), Metatable (copy)
	return (setmetatable({
		["$$typeof"] = ReactSymbols.REACT_BINDING_TYPE,
		[BindingImpl] = setmetatable({ value = Value }, Metatable1),
		_source = _source
	}, Metatable))
end

function Module.create(Value)
	-- upvalues: EnableAllocationTrims (copy), ReactGlobalsModule (copy), Module (copy), BindingImpl (copy), Methods (copy), CreateSignalRobloxModule (copy), ReactSymbols (copy), Metatable (copy)
	if EnableAllocationTrims then
		local WithoutUpdater = Module.createWithoutUpdater(Value, if ReactGlobalsModule.__DEV__ then debug.traceback("Binding created at:", 3) else nil)
		local WithoutUpdaterEntry = WithoutUpdater[BindingImpl]
		
		return WithoutUpdater, function(p1)
			-- upvalues: Methods (upval), WithoutUpdaterEntry (copy)
			Methods.update(WithoutUpdaterEntry, p1)
		end
	else
		local SignalRobloxModule, SignalRobloxModule2 = CreateSignalRobloxModule()
		local Data = { value = Value, subscribe = SignalRobloxModule }
		
		function Data.update(Value)
			-- upvalues: Data (copy), SignalRobloxModule2 (copy)
			Data.value = Value
			SignalRobloxModule2(Value)
		end
		
		function Data.getValue()
			-- upvalues: Data (copy)
			return Data.value
		end
		
		return setmetatable({
			["$$typeof"] = ReactSymbols.REACT_BINDING_TYPE,
			[BindingImpl] = Data,
			_source = if ReactGlobalsModule.__DEV__ then debug.traceback("Binding created at:", 3) else nil
		}, Metatable), Data.update
	end
end

function Module.map(p1, Callback)
	-- upvalues: ReactGlobalsModule (copy), ReactSymbols (copy), Module (copy), BindingImpl (copy), Metatable (copy)
	if ReactGlobalsModule.__DEV__ then
		assert(typeof(p1) == "table" and p1["$$typeof"] == ReactSymbols.REACT_BINDING_TYPE, "Expected `self` to be a binding")
		assert(typeof(Callback) == "function", "Expected arg #1 to be a function")
	end
	return (setmetatable({
		["$$typeof"] = ReactSymbols.REACT_BINDING_TYPE,
		[BindingImpl] = {
			subscribe = function(Callback1)
				-- upvalues: Module (upval), p1 (copy), Callback (copy)
				return Module.subscribe(p1, function(p2)
					-- upvalues: Callback1 (copy), Callback (upval)
					Callback1(Callback(p2))
				end)
			end,
			update = function(_)
				error("Bindings created by Binding:map(fn) cannot be updated directly", 2)
			end,
			getValue = function()
				-- upvalues: Callback (copy), p1 (copy)
				return Callback(p1:getValue())
			end
		},
		_source = if ReactGlobalsModule.__DEV__ then debug.traceback("Mapped binding created at:", 3) else nil
	}, Metatable))
end

function Module.join(List)
	-- upvalues: ReactGlobalsModule (copy), ReactSymbols (copy), Module (copy), BindingImpl (copy), Metatable (copy)
	if ReactGlobalsModule.__DEV__ then
		assert(typeof(List) == "table", "Expected arg #1 to be of type table")
		
		for i, Value in List do
			if typeof(Value) ~= "table" or Value["$$typeof"] ~= ReactSymbols.REACT_BINDING_TYPE then
				error(("Expected arg #1 to contain only bindings, but key %q had a non-binding value"):format((tostring(i))), 2)
			end
		end
	end
	local function getValue()
		-- upvalues: List (copy)
		local T = {}
		
		for i, Value in pairs(List) do
			T[i] = Value:getValue()
		end
		return T
	end
	
	return (setmetatable({
		["$$typeof"] = ReactSymbols.REACT_BINDING_TYPE,
		[BindingImpl] = {
			subscribe = function(Callback)
				-- upvalues: List (copy), Module (upval), getValue (copy)
				local SubscribeResults = {}
				
				for i, Value in List do
					SubscribeResults[i] = Module.subscribe(Value, function(_)
						-- upvalues: Callback (copy), getValue (upval)
						Callback((getValue()))
					end)
				end
				return function()
					-- upvalues: SubscribeResults (ref)
					if SubscribeResults == nil then return end
					for _, SubscribeResult in SubscribeResults do
						SubscribeResult()
					end
					SubscribeResults = nil
				end
			end,
			update = function(_)
				error("Bindings created by joinBindings(...) cannot be updated directly", 2)
			end,
			getValue = function()
				-- upvalues: getValue (copy)
				return (getValue())
			end
		},
		_source = if ReactGlobalsModule.__DEV__ then debug.traceback("Joined binding created at:", 2) else nil
	}, Metatable))
end

return Module