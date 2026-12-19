local LuauPolyfillModule = require(script.Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local WeakMap = LuauPolyfillModule.WeakMap
local deepCyclicCopy = nil
local Callback1 = nil
local Callback = nil
local NewResult = LuauPolyfillModule.Set.new()

deepCyclicCopy = function(p1, p2, p3)
	-- upvalues: NewResult (copy), WeakMap (copy), Array (copy), Callback (ref), Callback1 (ref)
	local P1 = p2 or { keepPrototype = false, blacklist = NewResult }
	local NewWeakMap = if p3 then p3 else WeakMap.new()
	
	return if typeof(p1) == "table" then if NewWeakMap:has(p1) then NewWeakMap:get(p1) elseif Array.isArray(p1) then Callback(p1, P1, NewWeakMap) else Callback1(p1, P1, NewWeakMap) else p1
end

Callback1 = function(p1, p2, NewResult1)
	-- upvalues: Array (copy), Object (copy), deepCyclicCopy (ref), NewResult (copy)
	local t = {}
	
	if p2.keepPrototype then
		warn("Prototype copying is not supported")
	end
	local ReduceResult = Array.reduce(Object.keys(p1), function(p3, Key)
		-- upvalues: p1 (copy)
		p3[Key] = { value = p1[Key] }
		
		return p3
	end, {})
	NewResult1:set(p1, t)
	Array.forEach(Object.keys(ReduceResult), function(Key)
		-- upvalues: p2 (copy), ReduceResult (copy), deepCyclicCopy (upval), NewResult (upval), NewResult1 (copy)
		if p2.blacklist ~= nil and p2.blacklist:has(Key) then
			ReduceResult[Key] = nil
			
			return
		end
		local ReduceResultEntry = ReduceResult[Key]
		
		if typeof(ReduceResultEntry.value) ~= "nil" then
			ReduceResultEntry.value = deepCyclicCopy(ReduceResultEntry.value, { blacklist = NewResult, keepPrototype = p2.keepPrototype }, NewResult1)
		end
		ReduceResultEntry.configurable = true
	end)
	
	return Object.assign(t, Array.reduce(Object.keys(ReduceResult), function(p3, Key)
		-- upvalues: ReduceResult (copy)
		p3[Key] = ReduceResult[Key].value
		
		return p3
	end, {}))
end

Callback = function(p1, p2, NewResult1)
	-- upvalues: deepCyclicCopy (ref), NewResult (copy)
	local t = {}
	
	if p2.keepPrototype then
		warn("Prototype copying is not supported")
	end
	local CountP11 = #p1
	NewResult1:set(p1, t)
	
	for i = 1, CountP11 do
		t[i] = deepCyclicCopy(p1[i], { blacklist = NewResult, keepPrototype = p2.keepPrototype }, NewResult1)
	end
	return t
end

return { default = deepCyclicCopy }