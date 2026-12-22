local deepCyclicCopyTable = nil
local Callback = nil

deepCyclicCopyTable = function(Key, p1)
	-- upvalues: Callback (ref)
	local t = {}
	p1[Key] = t
	
	for i, value in pairs(Key) do
		t[i] = Callback(value, p1)
	end
	return t
end

Callback = function(p2, p3)
	-- upvalues: deepCyclicCopyTable (ref)
	if typeof(p2) ~= "table" then
		return p2
	end
	if p3[p2] then
		return p3[p2]
	end
	local DeepCyclicCopyTableResult = deepCyclicCopyTable(p2, p3)
	local Meta = getmetatable(p2)
	
	if Meta and typeof(Meta) == "table" then
		setmetatable(DeepCyclicCopyTableResult, Meta)
	end
	return DeepCyclicCopyTableResult
end

return function(p2, p3)
	-- upvalues: Callback (ref)
	local P5 = p3 or {}
	setmetatable(P5, { _mode = "kv" })
	
	return Callback(p2, P5)
end