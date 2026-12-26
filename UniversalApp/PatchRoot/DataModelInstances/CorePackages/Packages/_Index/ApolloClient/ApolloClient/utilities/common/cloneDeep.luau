-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Parent = script.Parent.Parent.Parent
local LuauPolyfillModule = require(Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Map = LuauPolyfillModule.Map
local ObjectModule = require(Parent.luaUtils.Object)
local InstanceofFunction = LuauPolyfillModule.instanceof
local Null = require(script.Parent.Parent.globals.null).NULL
local Callback = nil
local Module = {
	cloneDeep = function(p1)
		-- upvalues: Callback (ref)
		return Callback(p1)
	end
}
local List = {
	LuauPolyfillModule.Error,
	LuauPolyfillModule.Map,
	LuauPolyfillModule.WeakMap,
	LuauPolyfillModule.Set
}

Callback = function(Null1, p1)
	-- upvalues: Array (copy), Map (copy), Callback (ref), Null (copy), List (copy), InstanceofFunction (copy), ObjectModule (copy)
	if Array.isArray(Null1) then
		p1 = p1 or Map.new(nil)
		
		if p1:has(Null1) then
			return p1:get(Null1)
		else
			local SliceResult = Array.slice(Null1, 1)
			p1:set(Null1, SliceResult)
			Array.forEach(SliceResult, function(p2, Key)
				-- upvalues: SliceResult (copy), Callback (upval), p1 (ref)
				SliceResult[Key] = Callback(p2, p1)
			end)
			
			return SliceResult
		end
	elseif typeof(Null1) ~= "table" or Null1 == Null or not Array.every(List, function(p2): boolean
		-- upvalues: InstanceofFunction (upval), Null1 (copy)
		return not InstanceofFunction(Null1, p2)
	end) then
		return Null1
	else
		local p2 = p1 or Map.new(nil)
		
		if p2:has(Null1) then
			return p2:get(Null1)
		else
			local NewObject = ObjectModule.create(ObjectModule.getPrototypeOf(Null1))
			p2:set(Null1, NewObject)
			Array.forEach(ObjectModule.keys(Null1), function(Key)
				-- upvalues: NewObject (copy), Callback (upval), Null1 (copy), p2 (ref)
				NewObject[Key] = Callback(Null1[Key], p2)
			end)
			
			return NewObject
		end
	end
end

return Module