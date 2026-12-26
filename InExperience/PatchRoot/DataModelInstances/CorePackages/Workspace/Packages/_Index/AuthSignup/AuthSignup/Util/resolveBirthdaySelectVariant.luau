-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local function getManualSelectVariant(p1: number, p2) --[[ Line: 14 | Recovered 1 call inlined by the compiler ]]
	return if p1 >= 0 then p1 else p2 or 0
end

return function(p1, p2: number, p3, p4): boolean
	-- upvalues: getManualSelectVariant (copy)
	return p1 and (p4 or 1) <= getManualSelectVariant(p2, p3)
end