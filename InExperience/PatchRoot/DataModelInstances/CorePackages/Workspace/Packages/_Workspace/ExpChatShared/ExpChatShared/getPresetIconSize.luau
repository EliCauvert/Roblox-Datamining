-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local function ceilToEven(Value: number): number --[[ Line: 1 | Recovered 1 call inlined by the compiler ]]
	local Ceiled = math.ceil(Value)
	
	if Ceiled % 2 == 1 then
		Ceiled += 1
	end
	return (math.max(0, Ceiled))
end

return function(Scale: number): number
	-- upvalues: ceilToEven (copy)
	return ceilToEven(Scale * 3 / 4)
end