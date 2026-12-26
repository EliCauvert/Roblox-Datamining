-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.0ms ]]

local CollectionService = game:GetService("CollectionService")
local Parent = script.Parent.Parent.Parent.Parent
local ReactGlobalsModule = require(Parent.ReactGlobals)
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Object = LuauPolyfillModule.Object
local InspectFunction = LuauPolyfillModule.util.inspect
local Dev = ReactGlobalsModule.__DEV__
local Console = require(Parent.Shared).console
local ReactModule = require(Parent.React)
local ReactSymbols = require(Parent.Shared).ReactSymbols
local SingleEventManagerModule = require(script.Parent.SingleEventManager)
local Type = require(Parent.Shared).Type
local GetDefaultInstancePropertyModule = require(script.Parent.getDefaultInstanceProperty)
local _ = require(script.Parent.Parent["ReactRobloxHostTypes.roblox"])
local Tag = require(Parent.React).Tag
local _instanceToEventManager = {}
local _instanceToBindings = {}

local function identity(...)
	return ...
end

local function setRobloxInstanceProperty(p1, Key, p2)
	-- upvalues: GetDefaultInstancePropertyModule (copy)
	if p2 == nil then
		local Success, _ = pcall(p1.ResetPropertyToDefault, p1, Key)
		
		if Success then return end
		local _, DefaultInstancePropertyModule2 = GetDefaultInstancePropertyModule(p1.ClassName, Key)
		p2 = DefaultInstancePropertyModule2
	end
	p1[Key] = p2
end

local function removeBinding(Key, Key1) --[[ Line: 92 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: _instanceToBindings (copy)
	local InstanceToBinding = _instanceToBindings[Key]
	
	if InstanceToBinding ~= nil then
		InstanceToBinding[Key1]()
		InstanceToBinding[Key1] = nil
	end
end

local function attachBinding(Key, Key1, p1)
	-- upvalues: setRobloxInstanceProperty (copy), identity (copy), Console (copy), _instanceToBindings (copy), ReactModule (copy)
	local function updateBoundProperty(p2)
		-- upvalues: setRobloxInstanceProperty (upval), identity (upval), Key (copy), Key1 (copy), p1 (copy), Console (upval)
		local Success, Result = xpcall(setRobloxInstanceProperty, identity, Key, Key1, p2)
		
		if not Success then
			local Formatted = string.format("Error updating binding or ref assigned to key %s of '%s' (%s).\n\nUpdated value:\n  %s\n\nError:\n  %s\n\n%s\n", Key1, Key.Name, Key.ClassName, tostring(p2), Result, p1._source or "<enable DEV mode for stack>")
			Console.error(Formatted)
			error(Formatted, 0)
		end
	end
	
	if _instanceToBindings[Key] == nil then
		_instanceToBindings[Key] = {}
	end
	_instanceToBindings[Key][Key1] = ReactModule.__subscribeToBinding(p1, updateBoundProperty)
	updateBoundProperty(p1:getValue())
end

local function applyTags(Key, p1, p2)
	-- upvalues: Dev (copy), Console (copy), InspectFunction (copy), CollectionService (copy)
	if Dev and p2 ~= nil and typeof(p2) ~= "string" then
		Console.error("Type provided for ReactRoblox.Tag is invalid - tags should be specified as a single string, with individual tags delimited by spaces. Instead received:\n%s", InspectFunction(p2))
		
		return
	end
	local T = {}
	
	for i in string.gmatch(p1 or "", "%S+") do
		T[i] = true
	end
	local T1 = {}
	
	for i1 in string.gmatch(p2 or "", "%S+") do
		T1[i1] = true
	end
	for Tag, _ in T do
		if not T1[Tag] then
			CollectionService:RemoveTag(Key, Tag)
		end
	end
	for Tag, _ in T1 do
		if not T[Tag] then
			CollectionService:AddTag(Key, Tag)
		end
	end
end

local function removeAllTags(Key) --[[ Line: 168 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: CollectionService (copy)
	for _, Tag in CollectionService:GetTags(Key) do
		CollectionService:RemoveTag(Key, Tag)
	end
end

local function applyProp(Key, Key1, None, p3)
	-- upvalues: Type (copy), _instanceToEventManager (copy), SingleEventManagerModule (copy), ReactSymbols (copy), _instanceToBindings (copy), attachBinding (copy), Tag (copy), applyTags (copy), GetDefaultInstancePropertyModule (copy), removeBinding (copy)
	local OfResult = Type.of(Key1)
	
	if OfResult == Type.HostEvent or OfResult == Type.HostChangeEvent then
		local InstanceToEventManagerEntry = _instanceToEventManager[Key]
		
		if InstanceToEventManagerEntry == nil then
			InstanceToEventManagerEntry = SingleEventManagerModule.new(Key)
			_instanceToEventManager[Key] = InstanceToEventManagerEntry
		end
		local Name = Key1.name
		
		if OfResult == Type.HostChangeEvent then
			InstanceToEventManagerEntry:connectPropertyChange(Name, None)
		else
			InstanceToEventManagerEntry:connectEvent(Name, None)
		end
	else
		local IsTypeofMatch: boolean = typeof(None) == "table" and None["$$typeof"] == ReactSymbols.REACT_BINDING_TYPE
		
		if p3 ~= nil and (typeof(p3) == "table" and p3["$$typeof"] == ReactSymbols.REACT_BINDING_TYPE) then
			removeBinding(Key, Key1)
		end
		if IsTypeofMatch then
			attachBinding(Key, Key1, None)
			
			return
		end
		if Key1 == Tag then
			applyTags(Key, p3, None)
			
			return
		end
		local None1 = None
		
		if None1 == nil then
			local Success, _ = pcall(Key.ResetPropertyToDefault, Key, Key1)
			
			if Success then return end
			local _, DefaultInstancePropertyModule2 = GetDefaultInstancePropertyModule(Key.ClassName, Key1)
			None1 = DefaultInstancePropertyModule2
		end
		Key[Key1] = None1
	end
end

local function applyProps(p3, List)
	-- upvalues: applyProp (copy)
	for i, Value in List do
		if i ~= "ref" and i ~= "children" then
			applyProp(p3, i, Value)
		end
	end
end

local function setInitialProperties(p4, _, p5, _)
	-- upvalues: applyProps (copy), identity (copy), Console (copy), _instanceToEventManager (copy)
	local Success, Result = xpcall(applyProps, identity, p4, p5)
	
	if not Success then
		local Formatted = string.format("Error applying initial props to Roblox Instance '%s' (%s):\n  %s\n", p4.Name, p4.ClassName, (tostring(Result)))
		Console.error(Formatted)
		error(Formatted, 0)
	end
	if _instanceToEventManager[p4] ~= nil then
		_instanceToEventManager[p4]:resume()
	end
end

local function safelyApplyProperties(p4, p5, p6)
	-- upvalues: Object (copy), applyProp (copy)
	for i = 1, #p5, 2 do
		local v1 = p5[i]
		local None = p5[i + 1]
		
		if None == Object.None then
			None = nil
		end
		if v1 ~= "ref" and v1 ~= "children" then
			applyProp(p4, v1, None, p6[v1])
		end
	end
end

local function updateProperties(p7, p8, p9)
	-- upvalues: _instanceToEventManager (copy), safelyApplyProperties (copy), identity (copy), Console (copy)
	if _instanceToEventManager[p7] ~= nil then
		_instanceToEventManager[p7]:suspend()
	end
	local Success, Result = xpcall(safelyApplyProperties, identity, p7, p8, p9)
	
	if not Success then
		local Formatted = string.format("Error updating props on Roblox Instance '%s' (%s):\n  %s\n", p7.Name, p7.ClassName, Result)
		Console.error(Formatted)
		error(Formatted, 0)
	end
	if _instanceToEventManager[p7] ~= nil then
		_instanceToEventManager[p7]:resume()
	end
end

local _, Result = xpcall(function()
	return game:DefineFastFlag("ReactFixBindingMemoryLeak", false)
end, function(): boolean
	return true
end)

local function cleanupBindings(Key) --[[ Line: 318 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: _instanceToBindings (copy)
	local InstanceToBinding = _instanceToBindings[Key]
	
	if InstanceToBinding ~= nil then
		for _, Value in InstanceToBinding do
			Value()
		end
		_instanceToBindings[Key] = nil
	end
end

return {
	setInitialProperties = setInitialProperties,
	updateProperties = updateProperties,
	cleanupHostComponent = function(Key)
		-- upvalues: _instanceToEventManager (copy), Result (copy), _instanceToBindings (copy), CollectionService (copy), removeAllTags (copy), cleanupBindings (copy)
		if _instanceToEventManager[Key] ~= nil then
			_instanceToEventManager[Key] = nil
		end
		if Result then
			cleanupBindings(Key)
		elseif _instanceToBindings[Key] ~= nil then
			_instanceToBindings[Key] = nil
		end
		if typeof(Key) ~= "Instance" then return end
		removeAllTags(Key)
		for _, Descendant in Key:GetDescendants() do
			if _instanceToEventManager[Descendant] ~= nil then
				_instanceToEventManager[Descendant] = nil
			end
			if Result then
				cleanupBindings(Descendant)
			elseif _instanceToBindings[Descendant] ~= nil then
				_instanceToBindings[Descendant] = nil
			end
			removeAllTags(Key)
		end
	end,
	_instanceToEventManager = _instanceToEventManager,
	_instanceToBindings = _instanceToBindings
}