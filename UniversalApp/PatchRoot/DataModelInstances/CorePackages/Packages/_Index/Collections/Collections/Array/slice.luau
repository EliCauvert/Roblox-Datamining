-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local _ = require(script.Parent.Parent.Parent.ES7Types)

return function(p1, p2, p3)
	if typeof(p1) ~= "table" then
		error(string.format("Array.slice called on %s", (typeof(p1))))
	end
	local CountP0 = #p1
	local Value = p2 or 1
	local Value1 = if p3 == nil or CountP0 + 1 < p3 then CountP0 + 1 else p3
	
	if CountP0 + 1 < Value then
		return {}
	end
	local T = {}
	
	if Value < 1 then
		Value = math.max(CountP0 - math.abs(Value), 1)
	end
	if Value1 < 1 then
		Value1 = math.max(CountP0 - math.abs(Value1), 1)
	end
	local Largest: number = Value
	local Index = 1
	while Largest < Value1 do
		T[Index] = p1[Largest]
		Largest += 1
		Index += 1
	end
	return T
end