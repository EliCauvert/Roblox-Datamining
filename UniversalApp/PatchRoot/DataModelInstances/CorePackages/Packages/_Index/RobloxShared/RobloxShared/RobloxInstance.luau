local Parent = script.Parent
local Parent1 = Parent.Parent
local RobloxApiDumpModule = require(Parent.RobloxApiDump)
local GetTypeFunction = require(Parent1.JestGetType).getType
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local ExpectModule = require(Parent.expect)
local EqualsFunction = ExpectModule.equals
local IsObjectWithKeysFunction = ExpectModule.isObjectWithKeys
local IsAsymmetricFunction = ExpectModule.isAsymmetric

local function readPropUnsafe(p1, p2)
	return p1[p2]
end

local function readStyledPropUnsafe(p1, p2)
	return p1:GetStyled(p2)
end

local function writePropUnsafe(p1, Key, p2)
	p1[Key] = p2
end

local RobloxInstanceModule = {
	readProp = function(Key, p1)
		-- upvalues: readPropUnsafe (copy)
		return pcall(readPropUnsafe, Key, p1)
	end,
	readStyledProp = function(p1, p2)
		-- upvalues: readStyledPropUnsafe (copy)
		return pcall(readStyledPropUnsafe, p1, p2)
	end,
	writeProp = function(p1, p2, p3)
		-- upvalues: writePropUnsafe (copy)
		return pcall(writePropUnsafe, p1, p2, p3)
	end
}

local function listPropsUnsafe(ClassName)
	-- upvalues: RobloxApiDumpModule (copy)
	local t = {}
	local RobloxApiDumpModuleEntry = RobloxApiDumpModule[ClassName]
	while RobloxApiDumpModuleEntry ~= nil do
		for _, property in ipairs(RobloxApiDumpModuleEntry.Properties) do
			t[property] = true
		end
		RobloxApiDumpModuleEntry = RobloxApiDumpModule[RobloxApiDumpModuleEntry.Superclass]
	end
	return t
end

function RobloxInstanceModule.listProps(p1, p2)
	-- upvalues: listPropsUnsafe (copy), RobloxInstanceModule (copy), Object (copy), readStyledPropUnsafe (copy)
	local WarmRead = nil
	local UseStyledProperties = nil
	
	if typeof(p2) == "boolean" then
		WarmRead = p2
	elseif typeof(p2) == "table" then
		WarmRead = p2.warmRead
		UseStyledProperties = p2.useStyledProperties
	end
	local ListPropsUnsafeResult = listPropsUnsafe(p1.ClassName)
	
	for i in ListPropsUnsafeResult do
		local StyledProp2 = nil
		local StyledProp = nil
		if UseStyledProperties then
			StyledProp, StyledProp2 = RobloxInstanceModule.readStyledProp(p1, i)
			
			if not StyledProp then
				StyledProp, StyledProp2 = RobloxInstanceModule.readProp(p1, i)
			end
		else
			StyledProp, StyledProp2 = RobloxInstanceModule.readProp(p1, i)
		end
		if StyledProp then
			ListPropsUnsafeResult[i] = if StyledProp2 == nil then Object.None else StyledProp2
		else
			ListPropsUnsafeResult[i] = nil
		end
	end
	if WarmRead then
		for i1 in ListPropsUnsafeResult do
			local Result = nil
			if UseStyledProperties then
				local Success
				Success, Result = pcall(readStyledPropUnsafe, p1, i1)
				
				if not Success then
					Result = p1[i1]
				end
			else
				Result = p1[i1]
			end
			ListPropsUnsafeResult[i1] = if Result == nil then Object.None else Result
		end
	end
	return ListPropsUnsafeResult
end

function RobloxInstanceModule.getTags(p3)
	local Success, Result = pcall(function()
		-- upvalues: p3 (copy)
		return p3:GetTags()
	end)
	
	return if Success then Result else {}
end

local t = {}
local t1 = {}

function RobloxInstanceModule.listDefaultProps(Key, UseStyledProperties)
	-- upvalues: t1 (copy), t (copy), RobloxInstanceModule (copy)
	local T = if UseStyledProperties then t1 else t
	local Entry = T[Key]
	
	if Entry ~= nil then
		return Entry
	end
	local Success, Result = pcall(Instance.new, Key)
	
	if not Success then
		error("Class type is abstract or not creatable - cannot list defaults")
	end
	local ListPropsResult = RobloxInstanceModule.listProps(Result, { useStyledProperties = UseStyledProperties })
	Result:Destroy()
	T[Key] = ListPropsResult
	
	return ListPropsResult
end

function RobloxInstanceModule.instanceSubsetEquality(p3, p4)
	-- upvalues: GetTypeFunction (copy), IsObjectWithKeysFunction (copy), Array (copy), Object (copy), RobloxInstanceModule (copy), EqualsFunction (copy)
	local function subsetEqualityWithContext(p5)
		-- upvalues: GetTypeFunction (upval), IsObjectWithKeysFunction (upval), Array (upval), Object (upval), RobloxInstanceModule (upval), EqualsFunction (upval), subsetEqualityWithContext (copy)
		return function(p6, p7)
			-- upvalues: p5 (ref), GetTypeFunction (upval), IsObjectWithKeysFunction (upval), Array (upval), Object (upval), RobloxInstanceModule (upval), EqualsFunction (upval), subsetEqualityWithContext (upval)
			p5 = p5 or {}
			
			return if GetTypeFunction(p6) == "Instance" and IsObjectWithKeysFunction(p7) then Array.every(Object.keys(p7), function(p8)
				-- upvalues: p7 (copy), IsObjectWithKeysFunction (upval), p5 (upval), RobloxInstanceModule (upval), p6 (copy), EqualsFunction (upval), subsetEqualityWithContext (upval)
				local v1 = p7[p8]
				
				if IsObjectWithKeysFunction(v1) then
					if p5[v1] then
						return false
					end
					p5[v1] = true
				end
				local Prop, Prop2 = RobloxInstanceModule.readProp(p6, p8)
				
				if Prop then
					Prop = EqualsFunction(Prop2, v1, { subsetEqualityWithContext(p5) })
				end
				p5[v1] = nil
				
				return Prop
			end) else nil
		end
	end
	
	local v1 = nil
	
	local function v32(p5, p6)
		-- upvalues: v1 (ref), GetTypeFunction (upval), IsObjectWithKeysFunction (upval), Array (upval), Object (upval), RobloxInstanceModule (upval), EqualsFunction (upval), subsetEqualityWithContext (copy)
		v1 = v1 or {}
		
		return if GetTypeFunction(p5) == "Instance" and IsObjectWithKeysFunction(p6) then Array.every(Object.keys(p6), function(p7)
			-- upvalues: p6 (copy), IsObjectWithKeysFunction (upval), v1 (upval), RobloxInstanceModule (upval), p5 (copy), EqualsFunction (upval), subsetEqualityWithContext (upval)
			local v2 = p6[p7]
			
			if IsObjectWithKeysFunction(v2) then
				if v1[v2] then
					return false
				end
				v1[v2] = true
			end
			local Prop, Prop2 = RobloxInstanceModule.readProp(p5, p7)
			
			if Prop then
				Prop = EqualsFunction(Prop2, v2, { subsetEqualityWithContext(v1) })
			end
			v1[v2] = nil
			
			return Prop
		end) else nil
	end
	
	return if v32 then v32(p3, p4) else v32
end

local Module = {}
RobloxInstanceModule.InstanceSubset = Module
Module.__index = Module

function Module.new(ClassName, List)
	-- upvalues: Module (copy)
	table.sort(List)
	local config = { ClassName = ClassName, subset = List }
	setmetatable(config, Module)
	
	return config
end

function RobloxInstanceModule.getInstanceSubset(Key, List, p3)
	-- upvalues: EqualsFunction (copy), IsAsymmetricFunction (copy), RobloxInstanceModule (copy), Module (copy)
	local P29 = p3 or {}
	local Subset = {}
	P29[Key] = Subset
	
	if EqualsFunction(Key, List) then
		return List, List
	end
	if typeof(List) ~= "table" or IsAsymmetricFunction(List) then
		return Key, List
	end
	local Subset1 = {}
	
	for i, value in pairs(List) do
		if typeof(value) ~= "table" then
			Subset1[i] = value
		end
	end
	for i1, value1 in pairs(List) do
		local Prop, Prop2 = RobloxInstanceModule.readProp(Key, i1)
		
		if Prop then
			if P29[Prop2] == nil then
				Subset1[i1] = {}
				Subset[i1], Subset1[i1] = RobloxInstanceModule.getInstanceSubset(Prop2, value1, P29)
			else
				error("Circular reference passed into .toMatchInstance(subset)")
			end
		end
	end
	return Module.new(Key.ClassName, Subset), (Module.new(if typeof(List) == "table" and rawget(List, "ClassName") then rawget(List, "ClassName") else Key.ClassName, Subset1))
end

return RobloxInstanceModule